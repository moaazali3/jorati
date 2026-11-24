using Jorati.Application.Features.Caregivers;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace Jorati.Api.Controllers;

[Authorize]
public class CaregiversController : ApiControllerBase
{
    [HttpPost("invites")]
    [ProducesResponseType(typeof(CaregiverInviteDto), StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> CreateInvite([FromBody] CreateCaregiverInviteCommand command)
    {
        var result = await Mediator.Send(command);
        return HandleResult(result);
    }

    [HttpPost("accept")]
    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status400BadRequest)]
    [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> AcceptInvite([FromBody] AcceptCaregiverInviteCommand command)
    {
        var result = await Mediator.Send(command);
        return HandleResult(result);
    }

    [HttpGet("patients")]
    [ProducesResponseType(typeof(IReadOnlyList<LinkedPatientDto>), StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> GetPatients()
    {
        var result = await Mediator.Send(new GetCaregiverPatientsQuery());
        return HandleResult(result);
    }
}
