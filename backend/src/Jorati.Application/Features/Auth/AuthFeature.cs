using FluentValidation;
using Jorati.Application.Common.Interfaces;
using Jorati.Domain.Common;
using Jorati.Domain.Entities;
using Jorati.Domain.Repositories;
using MediatR;

namespace Jorati.Application.Features.Auth;

public sealed record AuthResultDto(
    Guid UserId,
    string Email,
    string FullName,
    string Token,
    string PreferredLanguage,
    string TimezoneId);

public sealed record RegisterCommand(
    string Email,
    string Password,
    string FullName,
    string? PhoneNumber = null,
    string PreferredLanguage = "ar",
    string TimezoneId = "Africa/Cairo") : IRequest<Result<AuthResultDto>>;

public class RegisterCommandValidator : AbstractValidator<RegisterCommand>
{
    public RegisterCommandValidator()
    {
        RuleFor(x => x.Email).NotEmpty().EmailAddress();
        RuleFor(x => x.Password).NotEmpty().MinimumLength(6);
        RuleFor(x => x.FullName).NotEmpty().MaximumLength(150);
    }
}

public class RegisterCommandHandler : IRequestHandler<RegisterCommand, Result<AuthResultDto>>
{
    private readonly IUserRepository _userRepository;
    private readonly IUnitOfWork _unitOfWork;
    private readonly IJwtTokenGenerator _jwtTokenGenerator;
    private readonly IPasswordHasher _passwordHasher;

    public RegisterCommandHandler(
        IUserRepository userRepository,
        IUnitOfWork unitOfWork,
        IJwtTokenGenerator jwtTokenGenerator,
        IPasswordHasher passwordHasher)
    {
        _userRepository = userRepository;
        _unitOfWork = unitOfWork;
        _jwtTokenGenerator = jwtTokenGenerator;
        _passwordHasher = passwordHasher;
    }

    public async Task<Result<AuthResultDto>> Handle(RegisterCommand request, CancellationToken cancellationToken)
    {
        var existingUser = await _userRepository.GetByEmailAsync(request.Email, cancellationToken);
        if (existingUser != null)
        {
            return Result.Failure<AuthResultDto>(Error.Conflict("User.EmailExists", "A user with this email already exists."));
        }

        var passwordHash = _passwordHasher.HashPassword(request.Password);
        var user = User.Create(
            request.Email,
            passwordHash,
            request.FullName,
            request.PhoneNumber,
            request.PreferredLanguage,
            request.TimezoneId);

        await _userRepository.AddAsync(user, cancellationToken);
        await _unitOfWork.SaveChangesAsync(cancellationToken);

        var token = _jwtTokenGenerator.GenerateToken(user.Id, user.Email, user.FullName);
        return Result.Success(new AuthResultDto(
            user.Id,
            user.Email,
            user.FullName,
            token,
            user.PreferredLanguage,
            user.TimezoneId));
    }
}

public sealed record LoginCommand(string Email, string Password) : IRequest<Result<AuthResultDto>>;

public class LoginCommandValidator : AbstractValidator<LoginCommand>
{
    public LoginCommandValidator()
    {
        RuleFor(x => x.Email).NotEmpty().EmailAddress();
        RuleFor(x => x.Password).NotEmpty();
    }
}

public class LoginCommandHandler : IRequestHandler<LoginCommand, Result<AuthResultDto>>
{
    private readonly IUserRepository _userRepository;
    private readonly IJwtTokenGenerator _jwtTokenGenerator;
    private readonly IPasswordHasher _passwordHasher;

    public LoginCommandHandler(
        IUserRepository userRepository,
        IJwtTokenGenerator jwtTokenGenerator,
        IPasswordHasher passwordHasher)
    {
        _userRepository = userRepository;
        _jwtTokenGenerator = jwtTokenGenerator;
        _passwordHasher = passwordHasher;
    }

    public async Task<Result<AuthResultDto>> Handle(LoginCommand request, CancellationToken cancellationToken)
    {
        var user = await _userRepository.GetByEmailAsync(request.Email, cancellationToken);
        if (user == null || !_passwordHasher.VerifyPassword(request.Password, user.PasswordHash))
        {
            return Result.Failure<AuthResultDto>(Error.Unauthorized("Invalid email or password."));
        }

        var token = _jwtTokenGenerator.GenerateToken(user.Id, user.Email, user.FullName);
        return Result.Success(new AuthResultDto(
            user.Id,
            user.Email,
            user.FullName,
            token,
            user.PreferredLanguage,
            user.TimezoneId));
    }
}
