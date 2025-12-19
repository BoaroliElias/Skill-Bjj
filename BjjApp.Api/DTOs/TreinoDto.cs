using System.ComponentModel.DataAnnotations;

namespace BjjApp.Api.DTOs;

public class TreinoDto
{
    public int? Id { get; set; }
    
    [Required(ErrorMessage = "Data é obrigatória")]
    public DateTime Data { get; set; }
    
    [Required(ErrorMessage = "Duração é obrigatória")]
    [Range(1, 600, ErrorMessage = "Duração deve estar entre 1 e 600 minutos")]
    public int DuracaoMinutos { get; set; }
    
    [Required(ErrorMessage = "Tipo é obrigatório")]
    public string Tipo { get; set; } = string.Empty;
    
    public List<string> Tecnicas { get; set; } = new();
    
    public string? Anotacoes { get; set; }
}

