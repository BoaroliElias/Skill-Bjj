namespace BjjApp.Api.Models;

public class Treino
{
    public int Id { get; set; }
    public int UsuarioId { get; set; }
    public DateTime Data { get; set; }
    public int DuracaoMinutos { get; set; }
    public string Tipo { get; set; } = string.Empty;
    public string? Anotacoes { get; set; }
    public DateTime DataCriacao { get; set; } = DateTime.UtcNow;
    public DateTime? DataAtualizacao { get; set; }

    // Relacionamentos
    public User Usuario { get; set; } = null!;
    public ICollection<TreinoTecnica> TreinoTecnicas { get; set; } = new List<TreinoTecnica>();
}

