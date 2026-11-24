using FluentAssertions;
using Jorati.Domain.Entities;
using Jorati.Domain.Enums;
using Jorati.Domain.Events;
using Xunit;

namespace Jorati.Domain.UnitTests;

public class DomainUnitTests
{
    [Fact]
    public void Medication_Create_ShouldInitializeCorrectly()
    {
        // Arrange
        var userId = Guid.NewGuid();

        // Act
        var medication = Medication.Create(
            Guid.Empty,
            userId,
            "Aspirin",
            MedicationForm.Tablet,
            "100mg",
            1.0m,
            "tablet",
            "Take after meals",
            null,
            "#005F49",
            null,
            isCritical: true,
            DateTime.UtcNow);

        // Assert
        medication.Id.Should().NotBeEmpty();
        medication.UserId.Should().Be(userId);
        medication.Name.Should().Be("Aspirin");
        medication.IsCritical.Should().BeTrue();
        medication.IsActive.Should().BeTrue();
        medication.IsDeleted.Should().BeFalse();
    }

    [Fact]
    public void Medication_SoftDelete_ShouldSetIsDeletedAndDeactivate()
    {
        // Arrange
        var medication = Medication.Create(
            Guid.NewGuid(),
            Guid.NewGuid(),
            "Panadol",
            MedicationForm.Tablet,
            "500mg",
            2.0m,
            "tablets",
            null,
            null,
            null,
            null,
            false,
            DateTime.UtcNow);

        // Act
        medication.SoftDelete();

        // Assert
        medication.IsDeleted.Should().BeTrue();
        medication.IsActive.Should().BeFalse();
        medication.DeletedAtUtc.Should().NotBeNull();
    }

    [Fact]
    public void DoseEvent_MarkTaken_ShouldSetStatusAndCreateIntakeRecord()
    {
        // Arrange
        var eventId = Guid.NewGuid();
        var medId = Guid.NewGuid();
        var userId = Guid.NewGuid();
        var doseEvent = DoseEvent.Create(
            eventId,
            medId,
            userId,
            DateTime.UtcNow,
            "08:00",
            "Africa/Cairo");

        // Act
        var result = doseEvent.MarkTaken(1.0m, "self", "Taken with water", "mobile");

        // Assert
        result.IsSuccess.Should().BeTrue();
        doseEvent.Status.Should().Be(DoseStatus.Taken);
        doseEvent.ResolvedAtUtc.Should().NotBeNull();
        doseEvent.IntakeRecord.Should().NotBeNull();
        doseEvent.IntakeRecord!.AmountTaken.Should().Be(1.0m);
        doseEvent.IntakeRecord.Source.Should().Be("mobile");

        // Verify Domain Event was published
        doseEvent.DomainEvents.Should().ContainSingle(e => e is DoseTakenDomainEvent);
    }

    [Fact]
    public void DoseEvent_MarkTaken_WhenAlreadyTaken_ShouldReturnConflictFailure()
    {
        // Arrange
        var doseEvent = DoseEvent.Create(Guid.NewGuid(), Guid.NewGuid(), Guid.NewGuid(), DateTime.UtcNow, "08:00", "Africa/Cairo");
        doseEvent.MarkTaken(1.0m);

        // Act
        var result = doseEvent.MarkTaken(1.0m);

        // Assert
        result.IsFailure.Should().BeTrue();
        result.Error.Code.Should().Be("Dose.AlreadyTaken");
    }

    [Fact]
    public void CaregiverInvitation_Accept_ShouldLinkAndRaiseDomainEvent()
    {
        // Arrange
        var patientId = Guid.NewGuid();
        var caregiverId = Guid.NewGuid();
        var invite = CaregiverInvitation.Create(patientId, CaregiverRole.Manager, TimeSpan.FromHours(24));

        // Act
        var result = invite.Accept(caregiverId);

        // Assert
        result.IsSuccess.Should().BeTrue();
        invite.Status.Should().Be(InviteStatus.Accepted);
        invite.AcceptedByCaregiverId.Should().Be(caregiverId);
        invite.DomainEvents.Should().ContainSingle(e => e is CaregiverInviteAcceptedDomainEvent);
    }

    [Fact]
    public void CaregiverInvitation_Accept_WhenSelfLink_ShouldFail()
    {
        // Arrange
        var patientId = Guid.NewGuid();
        var invite = CaregiverInvitation.Create(patientId, CaregiverRole.Manager, TimeSpan.FromHours(24));

        // Act
        var result = invite.Accept(patientId);

        // Assert
        result.IsFailure.Should().BeTrue();
        result.Error.Code.Should().Be("Caregiver.SelfLink");
    }

    [Fact]
    public void Inventory_DeductDose_WhenBelowThreshold_ShouldRaiseLowStockEvent()
    {
        // Arrange
        var medId = Guid.NewGuid();
        var userId = Guid.NewGuid();
        var inventory = Inventory.Create(Guid.NewGuid(), medId, 5.0m, "pills", 3.0m);

        // Act
        inventory.DeductDose(3.0m, userId, "Aspirin");

        // Assert
        inventory.CurrentQuantity.Should().Be(2.0m);
        inventory.DomainEvents.Should().ContainSingle(e => e is LowStockDomainEvent);
    }
}
