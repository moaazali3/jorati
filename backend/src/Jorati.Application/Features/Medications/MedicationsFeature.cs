using FluentValidation;
using Jorati.Application.Common.Interfaces;
using Jorati.Domain.Common;
using Jorati.Domain.Entities;
using Jorati.Domain.Enums;
using Jorati.Domain.Repositories;
using MediatR;

namespace Jorati.Application.Features.Medications;

public sealed record DoseScheduleDto(
    ScheduleType ScheduleType,
    string TimezoneId,
    DateTime StartDate,
    DateTime? EndDate,
    int? TotalDoses,
    int GraceMinutes,
    int SnoozeMinutes,
    int RepeatEveryMinutes,
    int MaxRepeats,
    string? TimesOfDayJson,
    string? CustomDatesJson,
    string? WeekdaysJson,
    int? Hours,
    int? Days,
    int? DaysOn,
    int? DaysOff,
    int? MinHoursBetweenDoses);

public sealed record InventoryDto(
    decimal CurrentQuantity,
    string Unit,
    decimal LowStockThreshold,
    DateTime? ExpiryDate,
    DateTime? RefillReminderTimeUtc);

public sealed record MedicationDto(
    Guid Id,
    string Name,
    MedicationForm Form,
    string Strength,
    decimal DoseAmount,
    string DoseUnit,
    string? Notes,
    string? Instructions,
    string? ColorTag,
    string? PhotoUrl,
    bool IsCritical,
    bool IsActive,
    DateTime StartDate,
    DateTime? EndDate,
    DoseScheduleDto? Schedule,
    InventoryDto? Inventory);

public sealed record CreateMedicationCommand(
    Guid? Id,
    string Name,
    MedicationForm Form,
    string Strength,
    decimal DoseAmount,
    string DoseUnit,
    string? Notes,
    string? Instructions,
    string? ColorTag,
    string? PhotoUrl,
    bool IsCritical,
    DateTime StartDate,
    DateTime? EndDate,
    DoseScheduleDto? Schedule,
    InventoryDto? Inventory) : IRequest<Result<MedicationDto>>;

public class CreateMedicationCommandValidator : AbstractValidator<CreateMedicationCommand>
{
    public CreateMedicationCommandValidator()
    {
        RuleFor(x => x.Name).NotEmpty().MaximumLength(150);
        RuleFor(x => x.Strength).NotEmpty().MaximumLength(50);
        RuleFor(x => x.DoseAmount).GreaterThan(0);
        RuleFor(x => x.DoseUnit).NotEmpty().MaximumLength(30);
    }
}

public class CreateMedicationCommandHandler : IRequestHandler<CreateMedicationCommand, Result<MedicationDto>>
{
    private readonly IMedicationRepository _medicationRepository;
    private readonly ICurrentUserService _currentUserService;
    private readonly IUnitOfWork _unitOfWork;

    public CreateMedicationCommandHandler(
        IMedicationRepository medicationRepository,
        ICurrentUserService currentUserService,
        IUnitOfWork unitOfWork)
    {
        _medicationRepository = medicationRepository;
        _currentUserService = currentUserService;
        _unitOfWork = unitOfWork;
    }

    public async Task<Result<MedicationDto>> Handle(CreateMedicationCommand request, CancellationToken cancellationToken)
    {
        if (!_currentUserService.IsAuthenticated || !_currentUserService.UserId.HasValue)
        {
            return Result.Failure<MedicationDto>(Error.Unauthorized());
        }

        var userId = _currentUserService.UserId.Value;
        var medicationId = request.Id ?? Guid.NewGuid();

        var medication = Medication.Create(
            medicationId,
            userId,
            request.Name,
            request.Form,
            request.Strength,
            request.DoseAmount,
            request.DoseUnit,
            request.Notes,
            request.Instructions,
            request.ColorTag,
            request.PhotoUrl,
            request.IsCritical,
            request.StartDate,
            request.EndDate);

        if (request.Schedule != null)
        {
            var s = request.Schedule;
            var schedule = DoseSchedule.Create(
                Guid.NewGuid(),
                medication.Id,
                s.ScheduleType,
                s.TimezoneId,
                s.StartDate,
                s.EndDate,
                s.TotalDoses,
                s.GraceMinutes,
                s.SnoozeMinutes,
                s.RepeatEveryMinutes,
                s.MaxRepeats,
                s.TimesOfDayJson,
                s.CustomDatesJson,
                s.WeekdaysJson,
                s.Hours,
                s.Days,
                s.DaysOn,
                s.DaysOff,
                s.MinHoursBetweenDoses);

            medication.SetSchedule(schedule);
        }

        if (request.Inventory != null)
        {
            var inv = request.Inventory;
            var inventory = Inventory.Create(
                Guid.NewGuid(),
                medication.Id,
                inv.CurrentQuantity,
                inv.Unit,
                inv.LowStockThreshold,
                inv.ExpiryDate,
                inv.RefillReminderTimeUtc);

            medication.SetInventory(inventory);
        }

        await _medicationRepository.AddAsync(medication, cancellationToken);
        await _unitOfWork.SaveChangesAsync(cancellationToken);

        return Result.Success(MapToDto(medication));
    }

    public static MedicationDto MapToDto(Medication m)
    {
        DoseScheduleDto? scheduleDto = null;
        if (m.Schedule != null)
        {
            var s = m.Schedule;
            scheduleDto = new DoseScheduleDto(
                s.ScheduleType,
                s.TimezoneId,
                s.StartDate,
                s.EndDate,
                s.TotalDoses,
                s.GraceMinutes,
                s.SnoozeMinutes,
                s.RepeatEveryMinutes,
                s.MaxRepeats,
                s.TimesOfDayJson,
                s.CustomDatesJson,
                s.WeekdaysJson,
                s.Hours,
                s.Days,
                s.DaysOn,
                s.DaysOff,
                s.MinHoursBetweenDoses);
        }

        InventoryDto? inventoryDto = null;
        if (m.Inventory != null)
        {
            var inv = m.Inventory;
            inventoryDto = new InventoryDto(
                inv.CurrentQuantity,
                inv.Unit,
                inv.LowStockThreshold,
                inv.ExpiryDate,
                inv.RefillReminderTimeUtc);
        }

        return new MedicationDto(
            m.Id,
            m.Name,
            m.Form,
            m.Strength,
            m.DoseAmount,
            m.DoseUnit,
            m.Notes,
            m.Instructions,
            m.ColorTag,
            m.PhotoUrl,
            m.IsCritical,
            m.IsActive,
            m.StartDate,
            m.EndDate,
            scheduleDto,
            inventoryDto);
    }
}

public sealed record GetMedicationsQuery : IRequest<Result<IReadOnlyList<MedicationDto>>>;

public class GetMedicationsQueryHandler : IRequestHandler<GetMedicationsQuery, Result<IReadOnlyList<MedicationDto>>>
{
    private readonly IMedicationRepository _medicationRepository;
    private readonly ICurrentUserService _currentUserService;

    public GetMedicationsQueryHandler(IMedicationRepository medicationRepository, ICurrentUserService currentUserService)
    {
        _medicationRepository = medicationRepository;
        _currentUserService = currentUserService;
    }

    public async Task<Result<IReadOnlyList<MedicationDto>>> Handle(GetMedicationsQuery request, CancellationToken cancellationToken)
    {
        if (!_currentUserService.IsAuthenticated || !_currentUserService.UserId.HasValue)
            return Result.Failure<IReadOnlyList<MedicationDto>>(Error.Unauthorized());

        var medications = await _medicationRepository.GetActiveByUserIdAsync(_currentUserService.UserId.Value, cancellationToken);
        var dtos = medications.Select(CreateMedicationCommandHandler.MapToDto).ToList();
        return Result.Success<IReadOnlyList<MedicationDto>>(dtos);
    }
}

public sealed record DeleteMedicationCommand(Guid Id) : IRequest<Result>;

public class DeleteMedicationCommandHandler : IRequestHandler<DeleteMedicationCommand, Result>
{
    private readonly IMedicationRepository _medicationRepository;
    private readonly ICurrentUserService _currentUserService;
    private readonly IUnitOfWork _unitOfWork;

    public DeleteMedicationCommandHandler(
        IMedicationRepository medicationRepository,
        ICurrentUserService currentUserService,
        IUnitOfWork unitOfWork)
    {
        _medicationRepository = medicationRepository;
        _currentUserService = currentUserService;
        _unitOfWork = unitOfWork;
    }

    public async Task<Result> Handle(DeleteMedicationCommand request, CancellationToken cancellationToken)
    {
        if (!_currentUserService.IsAuthenticated || !_currentUserService.UserId.HasValue)
            return Result.Failure(Error.Unauthorized());

        var medication = await _medicationRepository.GetByIdAsync(request.Id, _currentUserService.UserId.Value, cancellationToken);
        if (medication == null)
            return Result.Failure(Error.NotFound(nameof(Medication), request.Id));

        medication.SoftDelete();
        _medicationRepository.Update(medication);
        await _unitOfWork.SaveChangesAsync(cancellationToken);
        return Result.Success();
    }
}
