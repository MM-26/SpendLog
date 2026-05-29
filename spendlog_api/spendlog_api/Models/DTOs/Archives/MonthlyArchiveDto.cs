namespace spendlog_api.Models.DTOs.Archives;

/// <summary>
/// Monthly archive response payload.
/// </summary>
public class MonthlyArchiveDto
{
    public Guid Id { get; set; }

    public int Month { get; set; }

    public int Year { get; set; }

    public decimal Total { get; set; }

    public string MonthName { get; set; } = string.Empty;
}