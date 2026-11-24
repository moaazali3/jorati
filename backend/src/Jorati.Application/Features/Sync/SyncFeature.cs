using System.Text.Json;
using Jorati.Application.Common.Interfaces;
using Jorati.Application.Features.Doses;
using Jorati.Application.Features.Medications;
using Jorati.Domain.Common;
using Jorati.Domain.Entities;
using Jorati.Domain.Enums;
using Jorati.Domain.Repositories;
using MediatR;
using Microsoft.Extensions.Logging;

namespace Jorati.Application.Features.Sync;

public sealed record OutboxItemDto(
    string Id,
    string EntityType,
    string EntityId,
    string Operation,
    string Payload,
    DateTime CreatedAt);

public sealed record PushSyncCommand(List<OutboxItemDto> Items) : IRequest<Result<bool>>;

public class PushSyncCommandHandler : IRequestHandler<PushSyncCommand, Result<bool>>
{
    private readonly IMedicationRepository _medicationRepository;
    private readonly IDoseEventRepository _doseEventRepository;
    private readonly ICurrentUserService _currentUserService;
    private readonly IUnitOfWork _unitOfWork;
    private readonly ILogger<PushSyncCommandHandler> _logger;

    public PushSyncCommandHandler(
        IMedicationRepository medicationRepository,
        IDoseEventRepository doseEventRepository,
        ICurrentUserService currentUserService,
        IUnitOfWork unitOfWork,
        ILogger<PushSyncCommandHandler> logger)
    {
        _medicationRepository = medicationRepository;
        _doseEventRepository = doseEventRepository;
        _currentUserService = currentUserService;
        _unitOfWork = unitOfWork;
        _logger = logger;
    }

    public async Task<Result<bool>> Handle(PushSyncCommand request, CancellationToken cancellationToken)
    {
        if (!_currentUserService.IsAuthenticated || !_currentUserService.UserId.HasValue)
            return Result.Failure<bool>(Error.Unauthorized());

        var userId = _currentUserService.UserId.Value;

        foreach (var item in request.Items)
        {
            try
            {
                var op = item.Operation.ToLowerInvariant();
                var entityType = item.EntityType.ToLowerInvariant();

                if (entityType == "medication")
                {
                    if (Guid.TryParse(item.EntityId, out var medId))
                    {
                        if (op == "delete")
                        {
                            var existing = await _medicationRepository.GetByIdAsync(medId, userId, cancellationToken);
                            existing?.SoftDelete();
                        }
                    }
                }
                else if (entityType == "dose_event" || entityType == "doseevent")
                {
                    if (Guid.TryParse(item.EntityId, out var eventId))
                    {
                        var doseEvent = await _doseEventRepository.GetByIdAsync(eventId, userId, cancellationToken);
                        if (doseEvent != null)
                        {
                            using var doc = JsonDocument.Parse(item.Payload);
                            if (doc.RootElement.TryGetProperty("status", out var statusProp))
                            {
                                var statusStr = statusProp.GetString();
                                if (statusStr == "taken") doseEvent.MarkTaken(1.0m, "sync_mobile");
                                else if (statusStr == "skipped") doseEvent.MarkSkipped("sync_mobile");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                _logger.LogWarning(ex, "Failed to apply sync outbox item {EntityId}", item.EntityId);
            }
        }

        await _unitOfWork.SaveChangesAsync(cancellationToken);
        return Result.Success(true);
    }
}

public sealed record PullSyncResultDto(
    DateTime ServerTimestampUtc,
    IReadOnlyList<MedicationDto> Medications,
    IReadOnlyList<DoseEventDto> DoseEvents,
    IReadOnlyList<Guid> DeletedMedicationIds);

public sealed record PullSyncQuery(DateTime SinceUtc) : IRequest<Result<PullSyncResultDto>>;

public class PullSyncQueryHandler : IRequestHandler<PullSyncQuery, Result<PullSyncResultDto>>
{
    private readonly IMedicationRepository _medicationRepository;
    private readonly IDoseEventRepository _doseEventRepository;
    private readonly ICurrentUserService _currentUserService;

    public PullSyncQueryHandler(
        IMedicationRepository medicationRepository,
        IDoseEventRepository doseEventRepository,
        ICurrentUserService currentUserService)
    {
        _medicationRepository = medicationRepository;
        _doseEventRepository = doseEventRepository;
        _currentUserService = currentUserService;
    }

    public async Task<Result<PullSyncResultDto>> Handle(PullSyncQuery request, CancellationToken cancellationToken)
    {
        if (!_currentUserService.IsAuthenticated || !_currentUserService.UserId.HasValue)
            return Result.Failure<PullSyncResultDto>(Error.Unauthorized());

        var userId = _currentUserService.UserId.Value;

        var modifiedMeds = await _medicationRepository.GetAllModifiedSinceAsync(userId, request.SinceUtc, cancellationToken);
        var activeMeds = modifiedMeds.Where(m => !m.IsDeleted).Select(CreateMedicationCommandHandler.MapToDto).ToList();
        var deletedMedIds = modifiedMeds.Where(m => m.IsDeleted).Select(m => m.Id).ToList();

        var modifiedDoses = await _doseEventRepository.GetAllModifiedSinceAsync(userId, request.SinceUtc, cancellationToken);
        var doseDtos = modifiedDoses.Select(GetTodayDosesQueryHandler.MapToDto).ToList();

        var result = new PullSyncResultDto(
            DateTime.UtcNow,
            activeMeds,
            doseDtos,
            deletedMedIds);

        return Result.Success(result);
    }
}
