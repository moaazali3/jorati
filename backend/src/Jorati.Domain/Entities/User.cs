using Jorati.Domain.Common;

namespace Jorati.Domain.Entities;

public class User : AggregateRoot<Guid>
{
    public string Email { get; private set; } = string.Empty;
    public string PasswordHash { get; private set; } = string.Empty;
    public string FullName { get; private set; } = string.Empty;
    public string? PhoneNumber { get; private set; }
    public string PreferredLanguage { get; private set; } = "ar";
    public string TimezoneId { get; private set; } = "Africa/Cairo";
    public string? DevicePushToken { get; private set; }
    public bool IsActive { get; private set; } = true;

    private readonly List<Medication> _medications = [];
    public IReadOnlyCollection<Medication> Medications => _medications.AsReadOnly();

    private readonly List<CaregiverInvitation> _sentInvitations = [];
    public IReadOnlyCollection<CaregiverInvitation> SentInvitations => _sentInvitations.AsReadOnly();

    private readonly List<CaregiverPatientLink> _caregiverLinks = [];
    public IReadOnlyCollection<CaregiverPatientLink> CaregiverLinks => _caregiverLinks.AsReadOnly();

    private readonly List<CaregiverPatientLink> _patientLinks = [];
    public IReadOnlyCollection<CaregiverPatientLink> PatientLinks => _patientLinks.AsReadOnly();

    private User() : base() { }

    public static User Create(
        string email,
        string passwordHash,
        string fullName,
        string? phoneNumber = null,
        string preferredLanguage = "ar",
        string timezoneId = "Africa/Cairo")
    {
        return new User
        {
            Id = Guid.NewGuid(),
            Email = email.Trim().ToLowerInvariant(),
            PasswordHash = passwordHash,
            FullName = fullName.Trim(),
            PhoneNumber = phoneNumber?.Trim(),
            PreferredLanguage = preferredLanguage,
            TimezoneId = timezoneId,
            CreatedAtUtc = DateTime.UtcNow
        };
    }

    public void UpdateProfile(string fullName, string? phoneNumber, string preferredLanguage, string timezoneId)
    {
        FullName = fullName.Trim();
        PhoneNumber = phoneNumber?.Trim();
        PreferredLanguage = preferredLanguage;
        TimezoneId = timezoneId;
        UpdatedAtUtc = DateTime.UtcNow;
    }

    public void SetDevicePushToken(string? token)
    {
        DevicePushToken = token;
        UpdatedAtUtc = DateTime.UtcNow;
    }

    public void ChangePassword(string newPasswordHash)
    {
        PasswordHash = newPasswordHash;
        UpdatedAtUtc = DateTime.UtcNow;
    }
}
