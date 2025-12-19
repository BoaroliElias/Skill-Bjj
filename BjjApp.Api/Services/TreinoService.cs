using BjjApp.Api.DTOs;
using BjjApp.Api.Models;
using BjjApp.Api.Repositories;
using BjjApp.Api.Data;
using Microsoft.EntityFrameworkCore;

namespace BjjApp.Api.Services;

public class TreinoService : ITreinoService
{
    private readonly ITreinoRepository _treinoRepository;
    private readonly ApplicationDbContext _context;

    public TreinoService(ITreinoRepository treinoRepository, ApplicationDbContext context)
    {
        _treinoRepository = treinoRepository;
        _context = context;
    }

    public async Task<PagedResponseDto<TreinoResponseDto>> GetTreinosAsync(
        int usuarioId, 
        int page, 
        int pageSize, 
        DateTime? dataInicio, 
        DateTime? dataFim)
    {
        var treinos = await _treinoRepository.GetTreinosByUsuarioIdAsync(usuarioId, page, pageSize, dataInicio, dataFim);
        var total = await _treinoRepository.GetTotalTreinosByUsuarioIdAsync(usuarioId, dataInicio, dataFim);
        var totalPaginas = (int)Math.Ceiling(total / (double)pageSize);

        var treinosDto = treinos.Select(t => MapToResponseDto(t)).ToList();

        return new PagedResponseDto<TreinoResponseDto>
        {
            Dados = treinosDto,
            Total = total,
            Pagina = page,
            TotalPaginas = totalPaginas
        };
    }

    public async Task<TreinoResponseDto?> GetTreinoByIdAsync(int id, int usuarioId)
    {
        var treino = await _treinoRepository.GetTreinoByIdAsync(id, usuarioId);
        return treino != null ? MapToResponseDto(treino) : null;
    }

    public async Task<TreinoResponseDto> CreateTreinoAsync(TreinoDto treinoDto, int usuarioId)
    {
        var treino = new Treino
        {
            UsuarioId = usuarioId,
            Data = treinoDto.Data,
            DuracaoMinutos = treinoDto.DuracaoMinutos,
            Tipo = treinoDto.Tipo,
            Anotacoes = treinoDto.Anotacoes,
            DataCriacao = DateTime.UtcNow
        };

        // Adicionar técnicas
        await AdicionarTecnicasAsync(treino, treinoDto.Tecnicas);

        var treinoCriado = await _treinoRepository.CreateTreinoAsync(treino);
        return MapToResponseDto(treinoCriado);
    }

    public async Task<TreinoResponseDto?> UpdateTreinoAsync(int id, TreinoDto treinoDto, int usuarioId)
    {
        var treino = await _treinoRepository.GetTreinoByIdAsync(id, usuarioId);
        if (treino == null)
        {
            return null;
        }

        treino.Data = treinoDto.Data;
        treino.DuracaoMinutos = treinoDto.DuracaoMinutos;
        treino.Tipo = treinoDto.Tipo;
        treino.Anotacoes = treinoDto.Anotacoes;
        treino.DataAtualizacao = DateTime.UtcNow;

        // Remover técnicas antigas
        _context.TreinoTecnicas.RemoveRange(treino.TreinoTecnicas);

        // Adicionar novas técnicas
        await AdicionarTecnicasAsync(treino, treinoDto.Tecnicas);

        var treinoAtualizado = await _treinoRepository.UpdateTreinoAsync(treino);
        return MapToResponseDto(treinoAtualizado);
    }

    public async Task<bool> DeleteTreinoAsync(int id, int usuarioId)
    {
        return await _treinoRepository.DeleteTreinoAsync(id, usuarioId);
    }

    private async Task AdicionarTecnicasAsync(Treino treino, List<string> nomesTecnicas)
    {
        foreach (var nomeTecnica in nomesTecnicas)
        {
            var tecnica = await _context.Tecnicas
                .FirstOrDefaultAsync(t => t.Nome.ToLower() == nomeTecnica.ToLower());

            if (tecnica == null)
            {
                tecnica = new Tecnica
                {
                    Nome = nomeTecnica,
                    DataCriacao = DateTime.UtcNow
                };
                _context.Tecnicas.Add(tecnica);
                await _context.SaveChangesAsync();
            }

            treino.TreinoTecnicas.Add(new TreinoTecnica
            {
                Treino = treino,
                Tecnica = tecnica
            });
        }
    }

    private TreinoResponseDto MapToResponseDto(Treino treino)
    {
        return new TreinoResponseDto
        {
            Id = treino.Id,
            Data = treino.Data,
            DuracaoMinutos = treino.DuracaoMinutos,
            Tipo = treino.Tipo,
            Tecnicas = treino.TreinoTecnicas.Select(tt => tt.Tecnica.Nome).ToList(),
            Anotacoes = treino.Anotacoes,
            DataCriacao = treino.DataCriacao,
            DataAtualizacao = treino.DataAtualizacao
        };
    }
}

