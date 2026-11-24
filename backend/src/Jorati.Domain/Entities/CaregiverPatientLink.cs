using Jorati.Domain.Common;
using Jorati.Domain.Enums;

namespace Jorati.Domain.Entities;

public class CaregiverPatientLink : AggregateRoot<Guid>
{
    public Guid PatientId { get; private set; }
    public Guid CaregiverId { get; private set; }
    public CaregiverRole Role { get; private set; }
    public bool IsActive { get; private set; } = true;
    public DateTime LinkedAtUtc { get; private set; }

    public User? Patient { get; private set; }
    public User? Caregiver { get; private set; }

    private CaregiverPatientLink() : base() { }

    public static CaregiverPatientLink Create(
        Guid patientId,
        Guid caregiverId,
        CaregiverRole role)
    {
        return new CaregiverPatientLink
        {
            Id = Guid.NewGuid(),
            PatientId = patientId,
            CaregiverId = caregiverId,
            Role = role,
            IsActive = true,
            LinkedAtUtc = DateTime.UtcNow,
            CreatedAtUtc = DateTime.UtcNow
        };
    }

    public void Revoke()
    {
        IsActive = false;
        UpdatedAtUtc = DateTime.UtcNow;
    }
}
