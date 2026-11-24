using Jorati.Application.Common.Interfaces;
using Jorati.Domain.Common;
using Jorati.Domain.Entities;
using Jorati.Domain.Enums;
using Jorati.Domain.Repositories;
using MediatR;

namespace Jorati.Application.Features.Doses;

public sealed record IntakeRecordDto(
    Guid Id,
    DateTime TakenAtUtc,
    decimal AmountTaken,
    string? Note,
    string Source);

public sealed record DoseEventDto(
    Guid Id,
    Guid MedicationId,
    DateTime ScheduledAtUtc,
    string LocalWallClock,
    string TimezoneId,
    DoseStatus Status,
    int? NotificationId,
    DateTime? ResolvedAtUtc,
    string? ResolvedBy,
    IntakeRecordDto? IntakeRecord);

public sealed record RecordDoseTakenCommand(
    Guid DoseEventId,
    decimal AmountTaken,
    string? Note = null,
    string Source = "mobile") : IRequest<Result>;

public class RecordDoseTakenCommandHandler : IRequestHandler<RecordDoseTakenCommand, Result>
{
    private readonly IDoseEventRepository _doseEventRepository;
    private readonly IMedicationRepository _medicationRepository;
    private readonly ICurrentUserService _currentUserService;
    private readonly IUnitOfWork _unitOfWork;

    public RecordDoseTakenCommandHandler(
        IDoseEventRepository doseEventRepository,
        IMedicationRepository medicationRepository,
        ICurrentUserService currentUserService,
        IUnitOfWork unitOfWork)
    {
        _doseEventRepository = doseEventRepository;
        _medicationRepository = medicationRepository;
        _currentUserService = currentUserService;
        _unitOfWork = unitOfWork;
    }

    public async Task<Result> Handle(RecordDoseTakenCommand request, CancellationToken cancellationToken)
    {
        if (!_currentUserService.IsAuthenticated || !_currentUserService.UserId.HasValue)
            return Result.Failure(Error.Unauthorized());

        var userId = _currentUserService.UserId.Value;
        var doseEvent = await _doseEventRepository.GetByIdAsync(request.DoseEventId, userId, cancellationToken);
        if (doseEvent == null)
            return Result.Failure(Error.NotFound(nameof(DoseEvent), request.DoseEventId));

        var result = doseEvent.MarkTaken(request.AmountTaken, resolvedBy: "self", note: request.Note, source: request.Source);
        if (result.IsFailure) return result;

        // Auto-deduct from medication inventory if configured
        var medication = await _medicationRepository.GetByIdAsync(doseEvent.MedicationId, userId, cancellationToken);
        if (medication?.Inventory != null)
        {
            medication.Inventory.DeductDose(request.AmountTaken, userId, medication.Name);
        }

        _doseEventRepository.Update(doseEvent);
        await _unitOfWork.SaveChangesAsync(cancellationToken);
        return Result.Success();
    }
}

public sealed record SkipDoseCommand(Guid DoseEventId) : IRequest<Result>;

public class SkipDoseCommandHandler : IRequestHandler<SkipDoseCommand, Result>
{
    private readonly IDoseEventRepository _doseEventRepository;
    private readonly ICurrentUserService _currentUserService;
    private readonly IUnitOfWork _unitOfWork;

    public SkipDoseCommandHandler(
        IDoseEventRepository doseEventRepository,
        ICurrentUserService currentUserService,
        IUnitOfWork unitOfWork)
    {
        _doseEventRepository = doseEventRepository;
        _currentUserService = currentUserService;
        _unitOfWork = unitOfWork;
    }

    public async Task<Result> Handle(SkipDoseCommand request, CancellationToken cancellationToken)
    {
        if (!_currentUserService.IsAuthenticated || !_currentUserService.UserId.HasValue)
            return Result.Failure(Error.Unauthorized());

        var userId = _currentUserService.UserId.Value;
        var doseEvent = await _doseEventRepository.GetByIdAsync(request.DoseEventId, userId, cancellationToken);
        if (doseEvent == null)
            return Result.Failure(Error.NotFound(nameof(DoseEvent), request.DoseEventId));

        var result = doseEvent.MarkSkipped("self");
        if (result.IsFailure) return result;

        _doseEventRepository.Update(doseEvent);
        await _unitOfWork.SaveChangesAsync(cancellationToken);
        return Result.Success();
    }
}

public sealed record GetTodayDosesQuery(DateTime Date) : IRequest<Result<IReadOnlyList<DoseEventDto>>>;

public class GetTodayDosesQueryHandler : IRequestHandler<GetTodayDosesQuery, Result<IReadOnlyList<DoseEventDto>>>
{
    private readonly IDoseEventRepository _doseEventRepository;
    private readonly ICurrentUserService _currentUserService;

    public GetTodayDosesQueryHandler(IDoseEventRepository doseEventRepository, ICurrentUserService currentUserService)
    {
        _doseEventRepository = doseEventRepository;
        _currentUserService = currentUserService;
    }

    public async Task<Result<IReadOnlyList<DoseEventDto>>> Handle(GetTodayDosesQuery request, CancellationToken cancellationToken)
    {
        if (!_currentUserService.IsAuthenticated || !_currentUserService.UserId.HasValue)
            return Result.Failure<IReadOnlyList<DoseEventDto>>(Error.Unauthorized());

        var startUtc = request.Date.Date;
        var endUtc = startUtc.AddDays(1).AddTicks(-1);

        var events = await _doseEventRepository.GetEventsForDayAsync(
            _currentUserService.UserId.Value,
            startUtc,
            endUtc,
            cancellationToken);

        var dtos = events.Select(MapToDto).ToList();
        return Result.Success<IReadOnlyList<DoseEventDto>>(dtos);
    }

    public static DoseEventDto MapToDto(DoseEvent e)
    {
        IntakeRecordDto? intakeDto = null;
        if (e.IntakeRecord != null)
        {
            var i = e.IntakeRecord;
            intakeDto = new IntakeRecordDto(i.Id, i.TakenAtUtc, i.AmountTaken, i.Note, i.Source);
        }

        return new DoseEventDto(
            e.Id,
            e.MedicationId,
            e.ScheduledAtUtc,
            e.LocalWallClock,
            e.TimezoneId,
            e.Status,
            e.NotificationId,
            e.ResolvedAtUtc,
            e.ResolvedBy,
            intakeDto);
    }
}
