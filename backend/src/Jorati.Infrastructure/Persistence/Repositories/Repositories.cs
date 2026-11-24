using Jorati.Domain.Entities;
using Jorati.Domain.Repositories;
using Microsoft.EntityFrameworkCore;

namespace Jorati.Infrastructure.Persistence.Repositories;

public class UnitOfWork : IUnitOfWork
{
    private readonly ApplicationDbContext _context;

    public UnitOfWork(ApplicationDbContext context)
    {
        _context = context;
    }

    public Task<int> SaveChangesAsync(CancellationToken cancellationToken = default)
    {
        return _context.SaveChangesAsync(cancellationToken);
    }
}

public class UserRepository : IUserRepository
{
    private readonly ApplicationDbContext _context;

    public UserRepository(ApplicationDbContext context)
    {
        _context = context;
    }

    public Task<User?> GetByIdAsync(Guid id, CancellationToken cancellationToken = default)
    {
        return _context.Users.FirstOrDefaultAsync(u => u.Id == id, cancellationToken);
    }

    public Task<User?> GetByEmailAsync(string email, CancellationToken cancellationToken = default)
    {
        return _context.Users.FirstOrDefaultAsync(u => u.Email == email.ToLowerInvariant(), cancellationToken);
    }

    public async Task AddAsync(User user, CancellationToken cancellationToken = default)
    {
        await _context.Users.AddAsync(user, cancellationToken);
    }

    public void Update(User user)
    {
        _context.Users.Update(user);
    }
}

public class MedicationRepository : IMedicationRepository
{
    private readonly ApplicationDbContext _context;

    public MedicationRepository(ApplicationDbContext context)
    {
        _context = context;
    }

    public Task<Medication?> GetByIdAsync(Guid id, Guid userId, CancellationToken cancellationToken = default)
    {
        return _context.Medications
            .Include(m => m.Schedule)
            .Include(m => m.Inventory)
            .FirstOrDefaultAsync(m => m.Id == id && m.UserId == userId, cancellationToken);
    }

    public async Task<IReadOnlyList<Medication>> GetActiveByUserIdAsync(Guid userId, CancellationToken cancellationToken = default)
    {
        return await _context.Medications
            .AsNoTracking()
            .Include(m => m.Schedule)
            .Include(m => m.Inventory)
            .Where(m => m.UserId == userId && m.IsActive)
            .OrderBy(m => m.Name)
            .ToListAsync(cancellationToken);
    }

    public async Task<IReadOnlyList<Medication>> GetAllModifiedSinceAsync(Guid userId, DateTime sinceUtc, CancellationToken cancellationToken = default)
    {
        return await _context.Medications
            .IgnoreQueryFilters() // To include soft-deleted ones for tombstone synchronization
            .AsNoTracking()
            .Include(m => m.Schedule)
            .Include(m => m.Inventory)
            .Where(m => m.UserId == userId && (m.CreatedAtUtc >= sinceUtc || (m.UpdatedAtUtc.HasValue && m.UpdatedAtUtc.Value >= sinceUtc)))
            .ToListAsync(cancellationToken);
    }

    public async Task AddAsync(Medication medication, CancellationToken cancellationToken = default)
    {
        await _context.Medications.AddAsync(medication, cancellationToken);
    }

    public void Update(Medication medication)
    {
        _context.Medications.Update(medication);
    }
}

public class DoseEventRepository : IDoseEventRepository
{
    private readonly ApplicationDbContext _context;

    public DoseEventRepository(ApplicationDbContext context)
    {
        _context = context;
    }

    public Task<DoseEvent?> GetByIdAsync(Guid id, Guid userId, CancellationToken cancellationToken = default)
    {
        return _context.DoseEvents
            .Include(e => e.IntakeRecord)
            .FirstOrDefaultAsync(e => e.Id == id && e.UserId == userId, cancellationToken);
    }

    public async Task<IReadOnlyList<DoseEvent>> GetEventsForDayAsync(Guid userId, DateTime startUtc, DateTime endUtc, CancellationToken cancellationToken = default)
    {
        return await _context.DoseEvents
            .AsNoTracking()
            .Include(e => e.IntakeRecord)
            .Where(e => e.UserId == userId && e.ScheduledAtUtc >= startUtc && e.ScheduledAtUtc <= endUtc)
            .OrderBy(e => e.ScheduledAtUtc)
            .ToListAsync(cancellationToken);
    }

    public async Task<IReadOnlyList<DoseEvent>> GetAllModifiedSinceAsync(Guid userId, DateTime sinceUtc, CancellationToken cancellationToken = default)
    {
        return await _context.DoseEvents
            .IgnoreQueryFilters()
            .AsNoTracking()
            .Include(e => e.IntakeRecord)
            .Where(e => e.UserId == userId && (e.CreatedAtUtc >= sinceUtc || (e.UpdatedAtUtc.HasValue && e.UpdatedAtUtc.Value >= sinceUtc)))
            .ToListAsync(cancellationToken);
    }

    public async Task AddRangeAsync(IEnumerable<DoseEvent> events, CancellationToken cancellationToken = default)
    {
        await _context.DoseEvents.AddRangeAsync(events, cancellationToken);
    }

    public void Update(DoseEvent doseEvent)
    {
        _context.DoseEvents.Update(doseEvent);
    }
}

public class CaregiverRepository : ICaregiverRepository
{
    private readonly ApplicationDbContext _context;

    public CaregiverRepository(ApplicationDbContext context)
    {
        _context = context;
    }

    public Task<CaregiverInvitation?> GetInvitationByCodeAsync(string code, CancellationToken cancellationToken = default)
    {
        return _context.CaregiverInvitations.FirstOrDefaultAsync(i => i.InviteCode == code, cancellationToken);
    }

    public async Task AddInvitationAsync(CaregiverInvitation invitation, CancellationToken cancellationToken = default)
    {
        await _context.CaregiverInvitations.AddAsync(invitation, cancellationToken);
    }

    public async Task AddLinkAsync(CaregiverPatientLink link, CancellationToken cancellationToken = default)
    {
        await _context.CaregiverPatientLinks.AddAsync(link, cancellationToken);
    }

    public async Task<IReadOnlyList<CaregiverPatientLink>> GetPatientsForCaregiverAsync(Guid caregiverId, CancellationToken cancellationToken = default)
    {
        return await _context.CaregiverPatientLinks
            .AsNoTracking()
            .Include(l => l.Patient)
            .Where(l => l.CaregiverId == caregiverId && l.IsActive)
            .ToListAsync(cancellationToken);
    }

    public async Task<IReadOnlyList<CaregiverPatientLink>> GetCaregiversForPatientAsync(Guid patientId, CancellationToken cancellationToken = default)
    {
        return await _context.CaregiverPatientLinks
            .AsNoTracking()
            .Include(l => l.Caregiver)
            .Where(l => l.PatientId == patientId && l.IsActive)
            .ToListAsync(cancellationToken);
    }
}
