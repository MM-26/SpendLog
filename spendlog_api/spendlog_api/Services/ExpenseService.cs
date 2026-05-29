using Microsoft.EntityFrameworkCore;
using spendlog_api.Data;
using spendlog_api.Models.DTOs.Expenses;
using spendlog_api.Models.Entities;
using spendlog_api.Services.Interfaces;

namespace spendlog_api.Services;

/// <summary>
/// Handles expense business logic.
/// </summary>
public class ExpenseService : IExpenseService
{
    private readonly AppDbContext _context;
    private readonly IArchiveService _archiveService;

    /// <summary>
    /// Initializes the service.
    /// </summary>
    public ExpenseService(
    AppDbContext context,
    IArchiveService archiveService)
    {
        _context = context;
        _archiveService = archiveService;
    }

    /// <summary>
    /// Gets current month expenses.
    /// </summary>
    public async Task<List<ExpenseDto>> GetCurrentMonthExpensesAsync(
        int userId,
        CancellationToken cancellationToken)
    {
        DateTime utcNow = DateTime.UtcNow;

        List<ExpenseDto> expenses = await _context.Expenses
            .Where(x =>
                x.UserId == userId &&
                x.CreatedAt.Year == utcNow.Year &&
                x.CreatedAt.Month == utcNow.Month)
            .OrderByDescending(x => x.CreatedAt)
            .Select(x => new ExpenseDto
            {
                Id = x.Id,
                Description = x.Description,
                Amount = x.Amount,
                CreatedAt = x.CreatedAt
            })
            .ToListAsync(cancellationToken);

        return expenses;
    }

    /// <summary>
    /// Gets current month total.
    /// </summary>
    public async Task<MonthlyTotalDto> GetMonthlyTotalAsync(
    int userId,
    CancellationToken cancellationToken)
    {
        DateTime utcNow = DateTime.UtcNow;

        double total =
            await _context.Expenses
                .Where(x =>
                    x.UserId == userId &&
                    x.CreatedAt.Year == utcNow.Year &&
                    x.CreatedAt.Month == utcNow.Month)
                .SumAsync(
                    x => (double)x.Amount,
                    cancellationToken);

        decimal finalTotal =
            Convert.ToDecimal(total);

        return new MonthlyTotalDto
        {
            Month = utcNow.Month,
            Year = utcNow.Year,
            Total = finalTotal
        };
    }

    /// <summary>
    /// Creates a new expense.
    /// </summary>
    public async Task<ExpenseDto> CreateExpenseAsync(
        int userId,
        CreateExpenseDto request,
        CancellationToken cancellationToken)
    {
        Expense expense = new()
        {
            Id = Guid.NewGuid(),
            UserId = userId,
            Description = request.Description.Trim(),
            Amount = request.Amount,
            CreatedAt = DateTime.UtcNow
        };

        await _context.Expenses.AddAsync(
            expense,
            cancellationToken);

        await _context.SaveChangesAsync(cancellationToken);

        return new ExpenseDto
        {
            Id = expense.Id,
            Description = expense.Description,
            Amount = expense.Amount,
            CreatedAt = expense.CreatedAt
        };
    }
    /// <summary>
    /// Updates an expense.
    /// </summary>
    public async Task<ExpenseDto?> UpdateExpenseAsync(
        int userId,
        Guid expenseId,
        UpdateExpenseDto request,
        CancellationToken cancellationToken)
    {
        Expense? expense =
            await _context.Expenses
                .FirstOrDefaultAsync(
                    x => x.Id == expenseId &&
                         x.UserId == userId,
                    cancellationToken);

        if (expense is null)
        {
            return null;
        }

        expense.Description =
            request.Description.Trim();
        expense.Amount =
            request.Amount;

        await _context.SaveChangesAsync(
            cancellationToken);

        bool archiveExists =
            await _context.MonthlyArchives
                .AnyAsync(
                    x => x.UserId == userId &&
                         x.Year == expense.CreatedAt.Year &&
                         x.Month == expense.CreatedAt.Month,
                    cancellationToken);

        if (archiveExists)
        {
            await _archiveService
                .RecalculateArchiveAsync(
                    userId,
                    expense.CreatedAt.Year,
                    expense.CreatedAt.Month,
                    cancellationToken);
        }

        return new ExpenseDto
        {
            Id = expense.Id,
            Description =
                expense.Description,
            Amount =
                expense.Amount,
            CreatedAt =
                expense.CreatedAt
        };
    }
    /// <summary>
    /// Deletes an expense.
    /// </summary>
    public async Task<bool> DeleteExpenseAsync(
    int userId,
    Guid expenseId,
    CancellationToken cancellationToken)
    {
        Expense? expense = await _context.Expenses
            .FirstOrDefaultAsync(
                x => x.Id == expenseId &&
                     x.UserId == userId,
                cancellationToken);

        if (expense is null)
        {
            return false;
        }

        int expenseYear = expense.CreatedAt.Year;
        int expenseMonth = expense.CreatedAt.Month;

        _context.Expenses.Remove(expense);

        await _context.SaveChangesAsync(cancellationToken);

        bool archiveExists =
            await _context.MonthlyArchives
                .AnyAsync(
                    x => x.UserId == userId &&
                         x.Year == expenseYear &&
                         x.Month == expenseMonth,
                    cancellationToken);

        if (archiveExists)
        {
            await _archiveService
                .RecalculateArchiveAsync(
                    userId,
                    expenseYear,
                    expenseMonth,
                    cancellationToken);
        }
        return true;
    }
}