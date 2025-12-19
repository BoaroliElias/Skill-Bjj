namespace BjjApp.Api.DTOs;

public class PagedResponseDto<T>
{
    public List<T> Dados { get; set; } = new();
    public int Total { get; set; }
    public int Pagina { get; set; }
    public int TotalPaginas { get; set; }
}

