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
