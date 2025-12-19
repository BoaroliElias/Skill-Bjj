using BjjApp.Api.Models;

namespace BjjApp.Api.Repositories;

public interface ITreinoRepository
{
    Task<IEnumerable<Treino>> GetTreinosByUsuarioIdAsync(int usuarioId, int page, int pageSize, DateTime? dataInicio, DateTime? dataFim);
    Task<int> GetTotalTreinosByUsuarioIdAsync(int usuarioId, DateTime? dataInicio, DateTime? dataFim);
    Task<Treino?> GetTreinoByIdAsync(int id, int usuarioId);
    Task<Treino> CreateTreinoAsync(Treino treino);
    Task<Treino> UpdateTreinoAsync(Treino treino);
    Task<bool> DeleteTreinoAsync(int id, int usuarioId);
}

