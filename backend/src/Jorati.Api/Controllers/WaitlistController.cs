using Microsoft.AspNetCore.Mvc;

namespace Jorati.Api.Controllers;

[ApiController]
[Route("api/v1/waitlist")]
public class WaitlistController : ControllerBase
{
    private readonly ILogger<WaitlistController> _logger;

    public WaitlistController(ILogger<WaitlistController> logger)
    {
        _logger = logger;
    }

    [HttpPost]
    public IActionResult Subscribe([FromBody] WaitlistRequest request)
    {
        if (string.IsNullOrWhiteSpace(request.Email) || !request.Email.Contains('@'))
        {
            return BadRequest(new { message = "Invalid email address." });
        }

        _logger.LogInformation("New Waitlist Subscriber: {Email}, Lang: {Lang}, Source: {Source}",
            request.Email, request.Lang, request.Source);

        return Ok(new { success = true, message = "Subscribed successfully." });
    }
}

public sealed record WaitlistRequest(string Email, string? Lang = "ar", string? Source = "landing");
