namespace BjjApp.Api.Models;

public class Tecnica
{
    public int Id { get; set; }
    public string Nome { get; set; } = string.Empty;
    public string? Categoria { get; set; }
    public string? Descricao { get; set; }
    public DateTime DataCriacao { get; set; } = DateTime.UtcNow;

    // Relacionamentos
    public ICollection<TreinoTecnica> TreinoTecnicas { get; set; } = new List<TreinoTecnica>();
}

