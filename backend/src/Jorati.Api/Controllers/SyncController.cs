using Jorati.Application.Features.Sync;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace Jorati.Api.Controllers;

[Authorize]
public class SyncController : ApiControllerBase
{
    [HttpPost("push")]
    [ProducesResponseType(typeof(bool), StatusCodes.Status200OK)]
    [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> Push([FromBody] List<OutboxItemDto> items)
    {
        var result = await Mediator.Send(new PushSyncCommand(items));
        return HandleResult(result);
    }

    [HttpGet("pull")]
    [ProducesResponseType(typeof(PullSyncResultDto), StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> Pull([FromQuery] DateTime? since)
    {
        var sinceUtc = since ?? DateTime.UtcNow.AddDays(-1);
        var result = await Mediator.Send(new PullSyncQuery(sinceUtc));
        return HandleResult(result);
    }
}
