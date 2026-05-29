namespace spendlog_api.Models.DTOs.Expenses;

/// <summary>
/// Request payload for creating an expense.
/// </summary>
public class CreateExpenseDto
{
    public string Description { get; set; } = string.Empty;

    public decimal Amount { get; set; }
}