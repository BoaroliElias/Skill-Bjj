using BjjApp.Api.DTOs;

namespace BjjApp.Api.Services;

public interface ITreinoService
{
    Task<PagedResponseDto<TreinoResponseDto>> GetTreinosAsync(int usuarioId, int page, int pageSize, DateTime? dataInicio, DateTime? dataFim);
    Task<TreinoResponseDto?> GetTreinoByIdAsync(int id, int usuarioId);
    Task<TreinoResponseDto> CreateTreinoAsync(TreinoDto treinoDto, int usuarioId);
    Task<TreinoResponseDto?> UpdateTreinoAsync(int id, TreinoDto treinoDto, int usuarioId);
    Task<bool> DeleteTreinoAsync(int id, int usuarioId);
}

