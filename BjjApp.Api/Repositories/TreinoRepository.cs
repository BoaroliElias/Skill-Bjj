using BjjApp.Api.Data;
using BjjApp.Api.Models;
using Microsoft.EntityFrameworkCore;

namespace BjjApp.Api.Repositories;

public class TreinoRepository : ITreinoRepository
{
    private readonly ApplicationDbContext _context;

    public TreinoRepository(ApplicationDbContext context)
    {
        _context = context;
    }

    public async Task<IEnumerable<Treino>> GetTreinosByUsuarioIdAsync(
        int usuarioId, 
        int page, 
        int pageSize, 
        DateTime? dataInicio, 
        DateTime? dataFim)
    {
        var query = _context.Treinos
            .Include(t => t.TreinoTecnicas)
                .ThenInclude(tt => tt.Tecnica)
            .Where(t => t.UsuarioId == usuarioId);

        if (dataInicio.HasValue)
        {
            query = query.Where(t => t.Data >= dataInicio.Value);
        }

        if (dataFim.HasValue)
        {
            query = query.Where(t => t.Data <= dataFim.Value);
        }

        return await query
            .OrderByDescending(t => t.Data)
            .Skip((page - 1) * pageSize)
            .Take(pageSize)
            .ToListAsync();
    }

    public async Task<int> GetTotalTreinosByUsuarioIdAsync(int usuarioId, DateTime? dataInicio, DateTime? dataFim)
    {
        var query = _context.Treinos.Where(t => t.UsuarioId == usuarioId);

        if (dataInicio.HasValue)
        {
            query = query.Where(t => t.Data >= dataInicio.Value);
        }

        if (dataFim.HasValue)
        {
            query = query.Where(t => t.Data <= dataFim.Value);
        }

        return await query.CountAsync();
    }

    public async Task<Treino?> GetTreinoByIdAsync(int id, int usuarioId)
    {
        return await _context.Treinos
            .Include(t => t.TreinoTecnicas)
                .ThenInclude(tt => tt.Tecnica)
            .FirstOrDefaultAsync(t => t.Id == id && t.UsuarioId == usuarioId);
    }

    public async Task<Treino> CreateTreinoAsync(Treino treino)
    {
        _context.Treinos.Add(treino);
        await _context.SaveChangesAsync();
        return treino;
    }

    public async Task<Treino> UpdateTreinoAsync(Treino treino)
    {
        treino.DataAtualizacao = DateTime.UtcNow;
        _context.Treinos.Update(treino);
        await _context.SaveChangesAsync();
        return treino;
    }

    public async Task<bool> DeleteTreinoAsync(int id, int usuarioId)
    {
        var treino = await _context.Treinos
            .FirstOrDefaultAsync(t => t.Id == id && t.UsuarioId == usuarioId);

        if (treino == null)
        {
            return false;
        }

        _context.Treinos.Remove(treino);
        await _context.SaveChangesAsync();
        return true;
    }
}

