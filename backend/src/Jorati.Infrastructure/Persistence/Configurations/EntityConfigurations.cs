using Jorati.Domain.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Jorati.Infrastructure.Persistence.Configurations;

public class UserConfiguration : IEntityTypeConfiguration<User>
{
    public void Configure(EntityTypeBuilder<User> builder)
    {
        builder.ToTable("users");
        builder.HasKey(u => u.Id);

        builder.Property(u => u.Email).HasMaxLength(255).IsRequired();
        builder.HasIndex(u => u.Email).IsUnique();

        builder.Property(u => u.FullName).HasMaxLength(150).IsRequired();
        builder.Property(u => u.PhoneNumber).HasMaxLength(30);
        builder.Property(u => u.PreferredLanguage).HasMaxLength(10).HasDefaultValue("ar");
        builder.Property(u => u.TimezoneId).HasMaxLength(50).HasDefaultValue("Africa/Cairo");
        builder.Property(u => u.DevicePushToken).HasMaxLength(512);

        builder.HasMany(u => u.Medications)
            .WithOne()
            .HasForeignKey(m => m.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasMany(u => u.SentInvitations)
            .WithOne()
            .HasForeignKey(i => i.PatientId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasMany(u => u.CaregiverLinks)
            .WithOne(l => l.Patient)
            .HasForeignKey(l => l.PatientId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasMany(u => u.PatientLinks)
            .WithOne(l => l.Caregiver)
            .HasForeignKey(l => l.CaregiverId)
            .OnDelete(DeleteBehavior.Cascade);
    }
}

public class MedicationConfiguration : IEntityTypeConfiguration<Medication>
{
    public void Configure(EntityTypeBuilder<Medication> builder)
    {
        builder.ToTable("medications");
        builder.HasKey(m => m.Id);

        builder.HasQueryFilter(m => !m.IsDeleted);

        builder.Property(m => m.Name).HasMaxLength(150).IsRequired();
        builder.Property(m => m.Form).HasConversion<string>().HasMaxLength(50);
        builder.Property(m => m.Strength).HasMaxLength(50).IsRequired();
        builder.Property(m => m.DoseAmount).HasPrecision(10, 2);
        builder.Property(m => m.DoseUnit).HasMaxLength(30).IsRequired();
        builder.Property(m => m.Notes).HasMaxLength(1000);
        builder.Property(m => m.Instructions).HasMaxLength(1000);
        builder.Property(m => m.ColorTag).HasMaxLength(30);
        builder.Property(m => m.PhotoUrl).HasMaxLength(500);

        builder.HasIndex(m => new { m.UserId, m.IsActive });

        builder.HasOne(m => m.Schedule)
            .WithOne()
            .HasForeignKey<DoseSchedule>(s => s.MedicationId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasOne(m => m.Inventory)
            .WithOne()
            .HasForeignKey<Inventory>(i => i.MedicationId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasMany(m => m.DoseEvents)
            .WithOne()
            .HasForeignKey(e => e.MedicationId)
            .OnDelete(DeleteBehavior.Cascade);
    }
}

public class DoseScheduleConfiguration : IEntityTypeConfiguration<DoseSchedule>
{
    public void Configure(EntityTypeBuilder<DoseSchedule> builder)
    {
        builder.ToTable("dose_schedules");
        builder.HasKey(s => s.Id);

        builder.Property(s => s.ScheduleType).HasConversion<string>().HasMaxLength(50);
        builder.Property(s => s.TimezoneId).HasMaxLength(50).IsRequired();

        // Storing JSON collections
        builder.Property(s => s.TimesOfDayJson).HasColumnType("jsonb");
        builder.Property(s => s.CustomDatesJson).HasColumnType("jsonb");
        builder.Property(s => s.WeekdaysJson).HasColumnType("jsonb");
    }
}

public class DoseEventConfiguration : IEntityTypeConfiguration<DoseEvent>
{
    public void Configure(EntityTypeBuilder<DoseEvent> builder)
    {
        builder.ToTable("dose_events");
        builder.HasKey(e => e.Id);

        builder.HasQueryFilter(e => !e.IsDeleted);

        builder.Property(e => e.LocalWallClock).HasMaxLength(10).IsRequired();
        builder.Property(e => e.TimezoneId).HasMaxLength(50).IsRequired();
        builder.Property(e => e.Status).HasConversion<string>().HasMaxLength(30);
        builder.Property(e => e.ResolvedBy).HasMaxLength(100);

        builder.HasIndex(e => new { e.UserId, e.ScheduledAtUtc, e.Status });

        builder.HasOne(e => e.IntakeRecord)
            .WithOne()
            .HasForeignKey<IntakeRecord>(r => r.DoseEventId)
            .OnDelete(DeleteBehavior.Cascade);
    }
}

public class IntakeRecordConfiguration : IEntityTypeConfiguration<IntakeRecord>
{
    public void Configure(EntityTypeBuilder<IntakeRecord> builder)
    {
        builder.ToTable("intake_records");
        builder.HasKey(r => r.Id);

        builder.Property(r => r.AmountTaken).HasPrecision(10, 2);
        builder.Property(r => r.Note).HasMaxLength(500);
        builder.Property(r => r.Source).HasMaxLength(50);

        builder.HasIndex(r => new { r.UserId, r.TakenAtUtc });
    }
}

public class InventoryConfiguration : IEntityTypeConfiguration<Inventory>
{
    public void Configure(EntityTypeBuilder<Inventory> builder)
    {
        builder.ToTable("inventories");
        builder.HasKey(i => i.Id);

        builder.Property(i => i.CurrentQuantity).HasPrecision(10, 2);
        builder.Property(i => i.LowStockThreshold).HasPrecision(10, 2);
        builder.Property(i => i.Unit).HasMaxLength(30).IsRequired();

        builder.HasMany(i => i.Logs)
            .WithOne()
            .HasForeignKey(l => l.MedicationId)
            .HasPrincipalKey(i => i.MedicationId)
            .OnDelete(DeleteBehavior.Cascade);
    }
}

public class InventoryLogConfiguration : IEntityTypeConfiguration<InventoryLog>
{
    public void Configure(EntityTypeBuilder<InventoryLog> builder)
    {
        builder.ToTable("inventory_logs");
        builder.HasKey(l => l.Id);

        builder.Property(l => l.ChangedQuantity).HasPrecision(10, 2);
        builder.Property(l => l.Type).HasMaxLength(50);
    }
}

public class CaregiverInvitationConfiguration : IEntityTypeConfiguration<CaregiverInvitation>
{
    public void Configure(EntityTypeBuilder<CaregiverInvitation> builder)
    {
        builder.ToTable("caregiver_invitations");
        builder.HasKey(i => i.Id);

        builder.Property(i => i.InviteCode).HasMaxLength(20).IsRequired();
        builder.HasIndex(i => i.InviteCode).IsUnique();

        builder.Property(i => i.Role).HasConversion<string>().HasMaxLength(30);
        builder.Property(i => i.Status).HasConversion<string>().HasMaxLength(30);
    }
}

public class CaregiverPatientLinkConfiguration : IEntityTypeConfiguration<CaregiverPatientLink>
{
    public void Configure(EntityTypeBuilder<CaregiverPatientLink> builder)
    {
        builder.ToTable("caregiver_patient_links");
        builder.HasKey(l => l.Id);

        builder.Property(l => l.Role).HasConversion<string>().HasMaxLength(30);
        builder.HasIndex(l => new { l.PatientId, l.CaregiverId }).IsUnique();
    }
}
