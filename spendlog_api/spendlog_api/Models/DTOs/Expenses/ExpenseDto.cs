namespace spendlog_api.Models.DTOs.Expenses;

/// <summary>
/// Expense response payload.
/// </summary>
public class ExpenseDto
{
    public Guid Id { get; set; }

    public string Description { get; set; } = string.Empty;

    public decimal Amount { get; set; }

    public DateTime CreatedAt { get; set; }
}