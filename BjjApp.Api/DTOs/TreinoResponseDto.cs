namespace BjjApp.Api.DTOs;

public class TreinoResponseDto
{
    public int Id { get; set; }
    public DateTime Data { get; set; }
    public int DuracaoMinutos { get; set; }
    public string Tipo { get; set; } = string.Empty;
    public List<string> Tecnicas { get; set; } = new();
    public string? Anotacoes { get; set; }
    public DateTime DataCriacao { get; set; }
    public DateTime? DataAtualizacao { get; set; }
}

