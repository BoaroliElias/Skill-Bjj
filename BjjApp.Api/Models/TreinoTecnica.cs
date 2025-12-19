namespace BjjApp.Api.Models;

public class TreinoTecnica
{
    public int TreinoId { get; set; }
    public int TecnicaId { get; set; }

    // Relacionamentos
    public Treino Treino { get; set; } = null!;
    public Tecnica Tecnica { get; set; } = null!;
}

