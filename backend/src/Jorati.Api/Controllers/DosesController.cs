using Jorati.Application.Features.Doses;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace Jorati.Api.Controllers;

[Authorize]
public class DosesController : ApiControllerBase
{
    [HttpGet("today")]
    [ProducesResponseType(typeof(IReadOnlyList<DoseEventDto>), StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> GetTodayDoses([FromQuery] DateTime? date)
    {
        var targetDate = date ?? DateTime.UtcNow;
        var result = await Mediator.Send(new GetTodayDosesQuery(targetDate));
        return HandleResult(result);
    }

    [HttpPost("{id:guid}/take")]
    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status400BadRequest)]
    [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> RecordDoseTaken(Guid id, [FromBody] RecordDoseTakenRequest request)
    {
        var result = await Mediator.Send(new RecordDoseTakenCommand(id, request.AmountTaken, request.Note, request.Source ?? "mobile"));
        return HandleResult(result);
    }

    [HttpPost("{id:guid}/skip")]
    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status400BadRequest)]
    [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> SkipDose(Guid id)
    {
        var result = await Mediator.Send(new SkipDoseCommand(id));
        return HandleResult(result);
    }
}

public sealed record RecordDoseTakenRequest(decimal AmountTaken, string? Note = null, string? Source = "mobile");
