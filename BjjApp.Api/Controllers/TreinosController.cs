using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Security.Claims;
using BjjApp.Api.DTOs;
using BjjApp.Api.Services;

namespace BjjApp.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class TreinosController : ControllerBase
{
    private readonly ITreinoService _treinoService;

    public TreinosController(ITreinoService treinoService)
    {
        _treinoService = treinoService;
    }

    private int GetUsuarioId()
    {
        var userIdClaim = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
        return int.Parse(userIdClaim ?? "0");
    }

    [HttpGet]
    public async Task<ActionResult<PagedResponseDto<TreinoResponseDto>>> GetTreinos(
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 20,
        [FromQuery] DateTime? dataInicio = null,
        [FromQuery] DateTime? dataFim = null)
    {
        var usuarioId = GetUsuarioId();
        var result = await _treinoService.GetTreinosAsync(usuarioId, page, pageSize, dataInicio, dataFim);
        return Ok(result);
    }

    [HttpGet("{id}")]
    public async Task<ActionResult<TreinoResponseDto>> GetTreino(int id)
    {
        var usuarioId = GetUsuarioId();
        var treino = await _treinoService.GetTreinoByIdAsync(id, usuarioId);

        if (treino == null)
        {
            return NotFound(new { mensagem = "Treino não encontrado" });
        }

        return Ok(treino);
    }

    [HttpPost]
    public async Task<ActionResult<TreinoResponseDto>> CreateTreino([FromBody] TreinoDto treinoDto)
    {
        if (!ModelState.IsValid)
        {
            return BadRequest(ModelState);
        }

        var usuarioId = GetUsuarioId();
        var treino = await _treinoService.CreateTreinoAsync(treinoDto, usuarioId);
        return CreatedAtAction(nameof(GetTreino), new { id = treino.Id }, treino);
    }

    [HttpPut("{id}")]
    public async Task<ActionResult<TreinoResponseDto>> UpdateTreino(int id, [FromBody] TreinoDto treinoDto)
    {
        if (!ModelState.IsValid)
        {
            return BadRequest(ModelState);
        }

        var usuarioId = GetUsuarioId();
        var treino = await _treinoService.UpdateTreinoAsync(id, treinoDto, usuarioId);

        if (treino == null)
        {
            return NotFound(new { mensagem = "Treino não encontrado" });
        }

        return Ok(treino);
    }

    [HttpDelete("{id}")]
    public async Task<IActionResult> DeleteTreino(int id)
    {
        var usuarioId = GetUsuarioId();
        var deleted = await _treinoService.DeleteTreinoAsync(id, usuarioId);

        if (!deleted)
        {
            return NotFound(new { mensagem = "Treino não encontrado" });
        }

        return NoContent();
    }
}

