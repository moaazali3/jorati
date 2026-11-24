using Jorati.Application.Common.Interfaces;
using Jorati.Domain.Common;
using Jorati.Domain.Entities;
using Jorati.Domain.Enums;
using Jorati.Domain.Repositories;
using MediatR;

namespace Jorati.Application.Features.Caregivers;

public sealed record CaregiverInviteDto(
    Guid Id,
    string InviteCode,
    CaregiverRole Role,
    DateTime ExpiresAtUtc);

public sealed record LinkedPatientDto(
    Guid PatientId,
    string FullName,
    string Email,
    CaregiverRole Role,
    DateTime LinkedAtUtc);

public sealed record CreateCaregiverInviteCommand(CaregiverRole Role = CaregiverRole.ReadOnly) : IRequest<Result<CaregiverInviteDto>>;

public class CreateCaregiverInviteCommandHandler : IRequestHandler<CreateCaregiverInviteCommand, Result<CaregiverInviteDto>>
{
    private readonly ICaregiverRepository _caregiverRepository;
    private readonly ICurrentUserService _currentUserService;
    private readonly IUnitOfWork _unitOfWork;

    public CreateCaregiverInviteCommandHandler(
        ICaregiverRepository caregiverRepository,
        ICurrentUserService currentUserService,
        IUnitOfWork unitOfWork)
    {
        _caregiverRepository = caregiverRepository;
        _currentUserService = currentUserService;
        _unitOfWork = unitOfWork;
    }

    public async Task<Result<CaregiverInviteDto>> Handle(CreateCaregiverInviteCommand request, CancellationToken cancellationToken)
    {
        if (!_currentUserService.IsAuthenticated || !_currentUserService.UserId.HasValue)
            return Result.Failure<CaregiverInviteDto>(Error.Unauthorized());

        var patientId = _currentUserService.UserId.Value;
        var invite = CaregiverInvitation.Create(patientId, request.Role, TimeSpan.FromHours(24));

        await _caregiverRepository.AddInvitationAsync(invite, cancellationToken);
        await _unitOfWork.SaveChangesAsync(cancellationToken);

        return Result.Success(new CaregiverInviteDto(invite.Id, invite.InviteCode, invite.Role, invite.ExpiresAtUtc));
    }
}

public sealed record AcceptCaregiverInviteCommand(string InviteCode) : IRequest<Result>;

public class AcceptCaregiverInviteCommandHandler : IRequestHandler<AcceptCaregiverInviteCommand, Result>
{
    private readonly ICaregiverRepository _caregiverRepository;
    private readonly ICurrentUserService _currentUserService;
    private readonly IUnitOfWork _unitOfWork;

    public AcceptCaregiverInviteCommandHandler(
        ICaregiverRepository caregiverRepository,
        ICurrentUserService currentUserService,
        IUnitOfWork unitOfWork)
    {
        _caregiverRepository = caregiverRepository;
        _currentUserService = currentUserService;
        _unitOfWork = unitOfWork;
    }

    public async Task<Result> Handle(AcceptCaregiverInviteCommand request, CancellationToken cancellationToken)
    {
        if (!_currentUserService.IsAuthenticated || !_currentUserService.UserId.HasValue)
            return Result.Failure(Error.Unauthorized());

        var caregiverId = _currentUserService.UserId.Value;
        var invite = await _caregiverRepository.GetInvitationByCodeAsync(request.InviteCode.Trim().ToUpperInvariant(), cancellationToken);
        if (invite == null)
            return Result.Failure(Error.NotFound("CaregiverInvitation", request.InviteCode));

        var acceptResult = invite.Accept(caregiverId);
        if (acceptResult.IsFailure)
            return acceptResult;

        var link = CaregiverPatientLink.Create(invite.PatientId, caregiverId, invite.Role);
        await _caregiverRepository.AddLinkAsync(link, cancellationToken);
        await _unitOfWork.SaveChangesAsync(cancellationToken);

        return Result.Success();
    }
}

public sealed record GetCaregiverPatientsQuery : IRequest<Result<IReadOnlyList<LinkedPatientDto>>>;

public class GetCaregiverPatientsQueryHandler : IRequestHandler<GetCaregiverPatientsQuery, Result<IReadOnlyList<LinkedPatientDto>>>
{
    private readonly ICaregiverRepository _caregiverRepository;
    private readonly ICurrentUserService _currentUserService;

    public GetCaregiverPatientsQueryHandler(ICaregiverRepository caregiverRepository, ICurrentUserService currentUserService)
    {
        _caregiverRepository = caregiverRepository;
        _currentUserService = currentUserService;
    }

    public async Task<Result<IReadOnlyList<LinkedPatientDto>>> Handle(GetCaregiverPatientsQuery request, CancellationToken cancellationToken)
    {
        if (!_currentUserService.IsAuthenticated || !_currentUserService.UserId.HasValue)
            return Result.Failure<IReadOnlyList<LinkedPatientDto>>(Error.Unauthorized());

        var links = await _caregiverRepository.GetPatientsForCaregiverAsync(_currentUserService.UserId.Value, cancellationToken);
        var dtos = links.Select(l => new LinkedPatientDto(
            l.PatientId,
            l.Patient?.FullName ?? string.Empty,
            l.Patient?.Email ?? string.Empty,
            l.Role,
            l.LinkedAtUtc)).ToList();

        return Result.Success<IReadOnlyList<LinkedPatientDto>>(dtos);
    }
}

public sealed record PatientDoseItemDto(
    Guid DoseId,
    Guid MedicationId,
    string MedicationName,
    string Strength,
    decimal DoseAmount,
    string DoseUnit,
    bool IsCritical,
    DateTime ScheduledAtUtc,
    string LocalWallClock,
    string Status,
    DateTime? ResolvedAtUtc,
    string? ResolvedBy,
    string Narrative);

public sealed record PatientDashboardDto(
    Guid PatientId,
    string FullName,
    string Email,
    int TotalDosesToday,
    int TakenDosesCount,
    int MissedDosesCount,
    int PendingDosesCount,
    bool HasCriticalAlert,
    IReadOnlyList<PatientDoseItemDto> Doses);

public sealed record GetPatientDashboardQuery(Guid PatientId, DateTime? TargetDateUtc = null) : IRequest<Result<PatientDashboardDto>>;

public class GetPatientDashboardQueryHandler : IRequestHandler<GetPatientDashboardQuery, Result<PatientDashboardDto>>
{
    private readonly ICaregiverRepository _caregiverRepository;
    private readonly IUserRepository _userRepository;
    private readonly IMedicationRepository _medicationRepository;
    private readonly IDoseEventRepository _doseEventRepository;
    private readonly ICurrentUserService _currentUserService;

    public GetPatientDashboardQueryHandler(
        ICaregiverRepository caregiverRepository,
        IUserRepository userRepository,
        IMedicationRepository medicationRepository,
        IDoseEventRepository doseEventRepository,
        ICurrentUserService currentUserService)
    {
        _caregiverRepository = caregiverRepository;
        _userRepository = userRepository;
        _medicationRepository = medicationRepository;
        _doseEventRepository = doseEventRepository;
        _currentUserService = currentUserService;
    }

    public async Task<Result<PatientDashboardDto>> Handle(GetPatientDashboardQuery request, CancellationToken cancellationToken)
    {
        if (!_currentUserService.IsAuthenticated || !_currentUserService.UserId.HasValue)
            return Result.Failure<PatientDashboardDto>(Error.Unauthorized());

        var caregiverId = _currentUserService.UserId.Value;

        // Verify active link
        var links = await _caregiverRepository.GetPatientsForCaregiverAsync(caregiverId, cancellationToken);
        var link = links.FirstOrDefault(l => l.PatientId == request.PatientId);
        if (link == null)
            return Result.Failure<PatientDashboardDto>(Error.Forbidden("Caregiver.NotLinked", "You are not authorized as a caregiver for this patient."));

        var patient = await _userRepository.GetByIdAsync(request.PatientId, cancellationToken);
        if (patient == null)
            return Result.Failure<PatientDashboardDto>(Error.NotFound("User", request.PatientId.ToString()));

        var targetDate = request.TargetDateUtc?.Date ?? DateTime.UtcNow.Date;
        var startUtc = targetDate;
        var endUtc = targetDate.AddDays(1).AddTicks(-1);

        var medications = await _medicationRepository.GetActiveByUserIdAsync(request.PatientId, cancellationToken);
        var medMap = medications.ToDictionary(m => m.Id);

        var doseEvents = await _doseEventRepository.GetEventsForDayAsync(request.PatientId, startUtc, endUtc, cancellationToken);

        var doseItems = new List<PatientDoseItemDto>();
        int takenCount = 0;
        int missedCount = 0;
        int pendingCount = 0;
        bool hasCriticalAlert = false;

        foreach (var dose in doseEvents)
        {
            var med = medMap.GetValueOrDefault(dose.MedicationId);
            var medName = med?.Name ?? "دواء غير محدد";
            var strength = med?.Strength ?? string.Empty;
            var amount = med?.DoseAmount ?? 1;
            var unit = med?.DoseUnit ?? "قرص";
            var isCritical = med?.IsCritical ?? false;

            string narrative;
            switch (dose.Status)
            {
                case DoseStatus.Taken:
                    takenCount++;
                    narrative = string.IsNullOrWhiteSpace(dose.ResolvedBy) || dose.ResolvedBy == "self"
                        ? $"تم أخذ الدواء بنجاح في موعده ({dose.LocalWallClock})"
                        : $"تم تسجيل أخذ الجرعة بواسطة ({dose.ResolvedBy})";
                    break;

                case DoseStatus.Snoozed:
                    pendingCount++;
                    narrative = $"المنبه رن وتم تأجيله (غفوة) - الموعد القادم: {dose.LocalWallClock}";
                    break;

                case DoseStatus.Skipped:
                    missedCount++;
                    if (isCritical) hasCriticalAlert = true;
                    narrative = isCritical
                        ? "🚨 تنبيه حرج: تم إغلاق المنبه وتخطي الجرعة دون أخذ الدواء!"
                        : "تم تخطي هذه الجرعة من قبل المريض";
                    break;

                case DoseStatus.Missed:
                    missedCount++;
                    if (isCritical) hasCriticalAlert = true;
                    narrative = isCritical
                        ? "🚨 تنبيه حرج: جرعة فائتة تجاوزت فترة السماح ولم يتم تأكيد أخذها!"
                        : "جرعة فائتة لم يتم أخذها";
                    break;

                default: // Pending
                    pendingCount++;
                    narrative = $"في الانتظار - موعد التذكير: {dose.LocalWallClock}";
                    break;
            }

            doseItems.Add(new PatientDoseItemDto(
                dose.Id,
                dose.MedicationId,
                medName,
                strength,
                amount,
                unit,
                isCritical,
                dose.ScheduledAtUtc,
                dose.LocalWallClock,
                dose.Status.ToString(),
                dose.ResolvedAtUtc,
                dose.ResolvedBy,
                narrative));
        }

        var dashboard = new PatientDashboardDto(
            patient.Id,
            patient.FullName,
            patient.Email,
            doseEvents.Count,
            takenCount,
            missedCount,
            pendingCount,
            hasCriticalAlert,
            doseItems);

        return Result.Success(dashboard);
    }
}

public sealed record CaregiverMarkDoseTakenCommand(Guid PatientId, Guid DoseId, string? Note = null) : IRequest<Result>;

public class CaregiverMarkDoseTakenCommandHandler : IRequestHandler<CaregiverMarkDoseTakenCommand, Result>
{
    private readonly ICaregiverRepository _caregiverRepository;
    private readonly IUserRepository _userRepository;
    private readonly IMedicationRepository _medicationRepository;
    private readonly IDoseEventRepository _doseEventRepository;
    private readonly ICurrentUserService _currentUserService;
    private readonly IUnitOfWork _unitOfWork;

    public CaregiverMarkDoseTakenCommandHandler(
        ICaregiverRepository caregiverRepository,
        IUserRepository userRepository,
        IMedicationRepository medicationRepository,
        IDoseEventRepository doseEventRepository,
        ICurrentUserService currentUserService,
        IUnitOfWork unitOfWork)
    {
        _caregiverRepository = caregiverRepository;
        _userRepository = userRepository;
        _medicationRepository = medicationRepository;
        _doseEventRepository = doseEventRepository;
        _currentUserService = currentUserService;
        _unitOfWork = unitOfWork;
    }

    public async Task<Result> Handle(CaregiverMarkDoseTakenCommand request, CancellationToken cancellationToken)
    {
        if (!_currentUserService.IsAuthenticated || !_currentUserService.UserId.HasValue)
            return Result.Failure(Error.Unauthorized());

        var caregiverId = _currentUserService.UserId.Value;

        // Verify active link
        var links = await _caregiverRepository.GetPatientsForCaregiverAsync(caregiverId, cancellationToken);
        var link = links.FirstOrDefault(l => l.PatientId == request.PatientId);
        if (link == null)
            return Result.Failure(Error.Forbidden("Caregiver.NotLinked", "You are not authorized as a caregiver for this patient."));

        var caregiver = await _userRepository.GetByIdAsync(caregiverId, cancellationToken);
        var caregiverName = caregiver?.FullName ?? "المرافق";

        var dose = await _doseEventRepository.GetByIdAsync(request.DoseId, request.PatientId, cancellationToken);
        if (dose == null)
            return Result.Failure(Error.NotFound("DoseEvent", request.DoseId.ToString()));

        var medication = await _medicationRepository.GetByIdAsync(dose.MedicationId, request.PatientId, cancellationToken);
        var amount = medication?.DoseAmount ?? 1m;

        var result = dose.MarkTaken(amount, resolvedBy: $"caregiver:{caregiverName}", note: request.Note, source: "caregiver_app");
        if (result.IsFailure)
            return result;

        await _unitOfWork.SaveChangesAsync(cancellationToken);
        return Result.Success();
    }
}
