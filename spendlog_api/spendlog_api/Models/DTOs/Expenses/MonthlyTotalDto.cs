namespace spendlog_api.Models.DTOs.Expenses;

/// <summary>
/// Current month total response payload.
/// </summary>
public class MonthlyTotalDto
{
    public int Month { get; set; }

    public int Year { get; set; }

    public decimal Total { get; set; }
}