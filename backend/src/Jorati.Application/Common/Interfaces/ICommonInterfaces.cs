namespace Jorati.Application.Common.Interfaces;

public interface ICurrentUserService
{
    Guid? UserId { get; }
    string? Email { get; }
    bool IsAuthenticated { get; }
}

public interface IDateTimeProvider
{
    DateTime UtcNow { get; }
}

public interface IJwtTokenGenerator
{
    string GenerateToken(Guid userId, string email, string fullName);
}

public interface IPasswordHasher
{
    string HashPassword(string password);
    bool VerifyPassword(string password, string passwordHash);
}

public interface IPushNotificationService
{
    Task<bool> SendPushAsync(string deviceToken, string title, string body, IDictionary<string, string>? data = null, CancellationToken cancellationToken = default);
}
