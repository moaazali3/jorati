using Jorati.Domain.Entities;

namespace Jorati.Domain.Repositories;

public interface IUnitOfWork
{
    Task<int> SaveChangesAsync(CancellationToken cancellationToken = default);
}

public interface IUserRepository
{
    Task<User?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default);
    Task<User?> GetByEmailAsync(string email, CancellationToken cancellationToken = default);
    Task AddAsync(User user, CancellationToken cancellationToken = default);
    void Update(User user);
}

public interface IMedicationRepository
{
    Task<Medication?> GetByIdAsync(Guid id, Guid userId, CancellationToken cancellationToken = default);
    Task<IReadOnlyList<Medication>> GetActiveByUserIdAsync(Guid userId, CancellationToken cancellationToken = default);
    Task<IReadOnlyList<Medication>> GetAllModifiedSinceAsync(Guid userId, DateTime sinceUtc, CancellationToken cancellationToken = default);
    Task AddAsync(Medication medication, CancellationToken cancellationToken = default);
    void Update(Medication medication);
}

public interface IDoseEventRepository
{
    Task<DoseEvent?> GetByIdAsync(Guid id, Guid userId, CancellationToken cancellationToken = default);
    Task<IReadOnlyList<DoseEvent>> GetEventsForDayAsync(Guid userId, DateTime startUtc, DateTime endUtc, CancellationToken cancellationToken = default);
    Task<IReadOnlyList<DoseEvent>> GetAllModifiedSinceAsync(Guid userId, DateTime sinceUtc, CancellationToken cancellationToken = default);
    Task AddRangeAsync(IEnumerable<DoseEvent> events, CancellationToken cancellationToken = default);
    void Update(DoseEvent doseEvent);
}

public interface ICaregiverRepository
{
    Task<CaregiverInvitation?> GetInvitationByCodeAsync(string code, CancellationToken cancellationToken = default);
    Task AddInvitationAsync(CaregiverInvitation invitation, CancellationToken cancellationToken = default);
    Task AddLinkAsync(CaregiverPatientLink link, CancellationToken cancellationToken = default);
    Task<IReadOnlyList<CaregiverPatientLink>> GetPatientsForCaregiverAsync(Guid caregiverId, CancellationToken cancellationToken = default);
    Task<IReadOnlyList<CaregiverPatientLink>> GetCaregiversForPatientAsync(Guid patientId, CancellationToken cancellationToken = default);
}
