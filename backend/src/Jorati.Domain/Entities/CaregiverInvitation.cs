using Jorati.Domain.Common;
using Jorati.Domain.Enums;
using Jorati.Domain.Events;

namespace Jorati.Domain.Entities;

public class CaregiverInvitation : AggregateRoot<Guid>
{
    public Guid PatientId { get; private set; }
    public string InviteCode { get; private set; } = string.Empty;
    public CaregiverRole Role { get; private set; }
    public InviteStatus Status { get; private set; } = InviteStatus.Pending;
    public DateTime ExpiresAtUtc { get; private set; }
    public DateTime? AcceptedAtUtc { get; private set; }
    public Guid? AcceptedByCaregiverId { get; private set; }

    private CaregiverInvitation() : base() { }

    public static CaregiverInvitation Create(
        Guid patientId,
        CaregiverRole role,
        TimeSpan validityDuration)
    {
        return new CaregiverInvitation
        {
            Id = Guid.NewGuid(),
            PatientId = patientId,
            InviteCode = GenerateUniqueInviteCode(),
            Role = role,
            Status = InviteStatus.Pending,
            ExpiresAtUtc = DateTime.UtcNow.Add(validityDuration),
            CreatedAtUtc = DateTime.UtcNow
        };
    }

    public Result Accept(Guid caregiverId)
    {
        if (caregiverId == PatientId)
            return Result.Failure(Error.Conflict("Caregiver.SelfLink", "A patient cannot be their own caregiver."));

        if (Status != InviteStatus.Pending)
            return Result.Failure(Error.Conflict("Caregiver.InvalidStatus", $"Invitation is {Status}."));

        if (DateTime.UtcNow > ExpiresAtUtc)
        {
            Status = InviteStatus.Expired;
            UpdatedAtUtc = DateTime.UtcNow;
            return Result.Failure(Error.Conflict("Caregiver.Expired", "Invitation code has expired."));
        }

        Status = InviteStatus.Accepted;
        AcceptedAtUtc = DateTime.UtcNow;
        AcceptedByCaregiverId = caregiverId;
        UpdatedAtUtc = DateTime.UtcNow;

        AddDomainEvent(new CaregiverInviteAcceptedDomainEvent(Id, PatientId, caregiverId));
        return Result.Success();
    }

    public void Revoke()
    {
        if (Status == InviteStatus.Pending)
        {
            Status = InviteStatus.Revoked;
            UpdatedAtUtc = DateTime.UtcNow;
        }
    }

    private static string GenerateUniqueInviteCode()
    {
        const string chars = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
        var random = new Random();
        var part1 = new string(Enumerable.Repeat(chars, 3).Select(s => s[random.Next(s.Length)]).ToArray());
        var part2 = new string(Enumerable.Repeat(chars, 3).Select(s => s[random.Next(s.Length)]).ToArray());
        return $"JR-{part1}-{part2}";
    }
}
