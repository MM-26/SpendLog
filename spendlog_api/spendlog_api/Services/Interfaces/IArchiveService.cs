using spendlog_api.Models.DTOs.Archives;
using spendlog_api.Models.DTOs.Expenses;

namespace spendlog_api.Services.Interfaces;

/// <summary>
/// Handles archive operations.
/// </summary>
public interface IArchiveService
{
    /// <summary>
    /// Gets all archives for a user.
    /// </summary>
    Task<List<MonthlyArchiveDto>> GetArchivesAsync(
        int userId,
        CancellationToken cancellationToken);

    /// <summary>
    /// Gets expenses for an archived month.
    /// </summary>
    Task<List<ExpenseDto>> GetArchiveExpensesAsync(
        int userId,
        int year,
        int month,
        CancellationToken cancellationToken);

    /// <summary>
    /// Generates missing monthly archives for all users.
    /// </summary>
    Task GenerateMissingArchivesAsync(
        CancellationToken cancellationToken);

    /// <summary>
    /// Recalculates archive total after deletion.
    /// </summary>
    Task RecalculateArchiveAsync(
        int userId,
        int year,
        int month,
        CancellationToken cancellationToken);
}