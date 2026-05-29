using spendlog_api.Models.DTOs.Expenses;
namespace spendlog_api.Services.Interfaces;

/// Handles expense operations.
public interface IExpenseService
{
    /// <summary>
    /// Gets current month expenses for a user.
    /// </summary>
    Task<List<ExpenseDto>> GetCurrentMonthExpensesAsync(
        int userId,
        CancellationToken cancellationToken);

    /// <summary>
    /// Gets current month total for a user.
    /// </summary>
    Task<MonthlyTotalDto> GetMonthlyTotalAsync(
        int userId,
        CancellationToken cancellationToken);

    /// <summary>
    /// Creates a new expense.
    /// </summary>
    Task<ExpenseDto> CreateExpenseAsync(
        int userId,
        CreateExpenseDto request,
        CancellationToken cancellationToken);
    /// <summary>
    /// Updates an expense.
    /// </summary>
    Task<ExpenseDto?> UpdateExpenseAsync(
        int userId,
        Guid expenseId,
        UpdateExpenseDto request,
        CancellationToken cancellationToken);
    /// <summary>
    /// Deletes an expense.
    /// </summary>
    Task<bool> DeleteExpenseAsync(
        int userId,
        Guid expenseId,
        CancellationToken cancellationToken);
}