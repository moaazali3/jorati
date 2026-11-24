using FluentAssertions;
using Jorati.Application.Common.Interfaces;
using Jorati.Application.Features.Auth;
using Jorati.Application.Features.Medications;
using Jorati.Domain.Entities;
using Jorati.Domain.Enums;
using Jorati.Domain.Repositories;
using NSubstitute;
using Xunit;

namespace Jorati.Application.UnitTests;

public class ApplicationUnitTests
{
    private readonly IUserRepository _userRepository = Substitute.For<IUserRepository>();
    private readonly IMedicationRepository _medicationRepository = Substitute.For<IMedicationRepository>();
    private readonly IUnitOfWork _unitOfWork = Substitute.For<IUnitOfWork>();
    private readonly IJwtTokenGenerator _jwtTokenGenerator = Substitute.For<IJwtTokenGenerator>();
    private readonly IPasswordHasher _passwordHasher = Substitute.For<IPasswordHasher>();
    private readonly ICurrentUserService _currentUserService = Substitute.For<ICurrentUserService>();

    [Fact]
    public async Task RegisterCommandHandler_WhenEmailIsNew_ShouldRegisterUserAndReturnToken()
    {
        // Arrange
        _userRepository.GetByEmailAsync("patient@jorati.app", Arg.Any<CancellationToken>())
            .Returns((User?)null);

        _passwordHasher.HashPassword("StrongP@ss123").Returns("hashed_secret");
        _jwtTokenGenerator.GenerateToken(Arg.Any<Guid>(), "patient@jorati.app", "Ahmad Ali")
            .Returns("jwt_token_sample");

        var handler = new RegisterCommandHandler(
            _userRepository,
            _unitOfWork,
            _jwtTokenGenerator,
            _passwordHasher);

        var command = new RegisterCommand("patient@jorati.app", "StrongP@ss123", "Ahmad Ali");

        // Act
        var result = await handler.Handle(command, CancellationToken.None);

        // Assert
        result.IsSuccess.Should().BeTrue();
        result.Value.Email.Should().Be("patient@jorati.app");
        result.Value.Token.Should().Be("jwt_token_sample");

        await _userRepository.Received(1).AddAsync(Arg.Any<User>(), Arg.Any<CancellationToken>());
        await _unitOfWork.Received(1).SaveChangesAsync(Arg.Any<CancellationToken>());
    }

    [Fact]
    public async Task RegisterCommandHandler_WhenEmailAlreadyExists_ShouldReturnConflictFailure()
    {
        // Arrange
        var existingUser = User.Create("existing@jorati.app", "hash", "Existing User");
        _userRepository.GetByEmailAsync("existing@jorati.app", Arg.Any<CancellationToken>())
            .Returns(existingUser);

        var handler = new RegisterCommandHandler(
            _userRepository,
            _unitOfWork,
            _jwtTokenGenerator,
            _passwordHasher);

        var command = new RegisterCommand("existing@jorati.app", "password", "Existing User");

        // Act
        var result = await handler.Handle(command, CancellationToken.None);

        // Assert
        result.IsFailure.Should().BeTrue();
        result.Error.Code.Should().Be("User.EmailExists");
        await _unitOfWork.DidNotReceive().SaveChangesAsync(Arg.Any<CancellationToken>());
    }

    [Fact]
    public async Task CreateMedicationCommandHandler_WhenUserNotAuthenticated_ShouldReturnUnauthorized()
    {
        // Arrange
        _currentUserService.IsAuthenticated.Returns(false);
        _currentUserService.UserId.Returns((Guid?)null);

        var handler = new CreateMedicationCommandHandler(
            _medicationRepository,
            _currentUserService,
            _unitOfWork);

        var command = new CreateMedicationCommand(
            null,
            "Vitamin C",
            MedicationForm.Tablet,
            "1000mg",
            1.0m,
            "tablet",
            null,
            null,
            null,
            null,
            false,
            DateTime.UtcNow,
            null,
            null,
            null);

        // Act
        var result = await handler.Handle(command, CancellationToken.None);

        // Assert
        result.IsFailure.Should().BeTrue();
        result.Error.Code.Should().Be("Auth.Unauthorized");
    }

    [Fact]
    public async Task CreateMedicationCommandHandler_WhenAuthenticated_ShouldAddMedication()
    {
        // Arrange
        var userId = Guid.NewGuid();
        _currentUserService.IsAuthenticated.Returns(true);
        _currentUserService.UserId.Returns(userId);

        var handler = new CreateMedicationCommandHandler(
            _medicationRepository,
            _currentUserService,
            _unitOfWork);

        var command = new CreateMedicationCommand(
            null,
            "Vitamin D3",
            MedicationForm.Drops,
            "5000IU",
            5.0m,
            "drops",
            "Take with food",
            null,
            "#005888",
            null,
            false,
            DateTime.UtcNow,
            null,
            null,
            null);

        // Act
        var result = await handler.Handle(command, CancellationToken.None);

        // Assert
        result.IsSuccess.Should().BeTrue();
        result.Value.Name.Should().Be("Vitamin D3");
        await _medicationRepository.Received(1).AddAsync(Arg.Any<Medication>(), Arg.Any<CancellationToken>());
        await _unitOfWork.Received(1).SaveChangesAsync(Arg.Any<CancellationToken>());
    }
}
