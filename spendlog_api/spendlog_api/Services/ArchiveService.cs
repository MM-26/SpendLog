using System.Globalization;
using Microsoft.EntityFrameworkCore;
using spendlog_api.Data;
using spendlog_api.Models.DTOs.Archives;
using spendlog_api.Models.DTOs.Expenses;
using spendlog_api.Models.Entities;
using spendlog_api.Services.Interfaces;

namespace spendlog_api.Services;

/// <summary>
/// Handles archive business logic.
/// </summary>
public class ArchiveService : IArchiveService
{
    private readonly AppDbContext _context;

    /// <summary>
    /// Initializes the service.
    /// </summary>
    public ArchiveService(AppDbContext context)
    {
        _context = context;
    }

    /// <summary>
    /// Gets all archives for a user.
    /// </summary>
    public async Task<List<MonthlyArchiveDto>>
        GetArchivesAsync(
            int userId,
            CancellationToken cancellationToken)
    {
        List<MonthlyArchiveDto> archives =
            await _context.MonthlyArchives
                .Where(x => x.UserId == userId)
                .OrderByDescending(x => x.Year)
                .ThenByDescending(x => x.Month)
                .Select(x => new MonthlyArchiveDto
                {
                    Id = x.Id,
                    Month = x.Month,
                    Year = x.Year,
                    Total = x.Total,
                    MonthName =
                        CultureInfo.InvariantCulture
                            .DateTimeFormat
                            .GetMonthName(x.Month)
                        + " "
                        + x.Year
                })
                .ToListAsync(cancellationToken);

        return archives;
    }

    /// <summary>
    /// Gets expenses for an archived month.
    /// </summary>
    public async Task<List<ExpenseDto>>
        GetArchiveExpensesAsync(
            int userId,
            int year,
            int month,
            CancellationToken cancellationToken)
    {
        bool archiveExists =
            await _context.MonthlyArchives
                .AnyAsync(
                    x => x.UserId == userId &&
                         x.Year == year &&
                         x.Month == month,
                    cancellationToken);

        if (!archiveExists)
        {
            return [];
        }

        List<ExpenseDto> expenses =
            await _context.Expenses
                .Where(x =>
                    x.UserId == userId &&
                    x.CreatedAt.Year == year &&
                    x.CreatedAt.Month == month)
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
    /// Generates missing archives for all users.
    /// </summary>
    public async Task GenerateMissingArchivesAsync(
        CancellationToken cancellationToken)
    {
        List<User> users = await _context.Users
            .ToListAsync(cancellationToken);

        DateTime utcNow = DateTime.UtcNow;

        foreach (User user in users)
        {
            DateTime currentMonth =
                new DateTime(
                    utcNow.Year,
                    utcNow.Month,
                    1);

            DateTime targetMonth =
                currentMonth.AddMonths(-1);

            while (true)
            {
                int year = targetMonth.Year;

                int month = targetMonth.Month;

                bool archiveExists =
                    await _context.MonthlyArchives
                        .AnyAsync(
                            x => x.UserId == user.Id &&
                                 x.Year == year &&
                                 x.Month == month,
                            cancellationToken);

                if (archiveExists)
                {
                    break;
                }

                double total =
                    await _context.Expenses
                        .Where(x =>
                            x.UserId == user.Id &&
                            x.CreatedAt.Year == year &&
                            x.CreatedAt.Month == month)
                        .SumAsync(
                            x => (double)x.Amount,
                            cancellationToken);

                decimal finalTotal =
                    Convert.ToDecimal(total);

                bool hasExpenses =
                    finalTotal > 0;

                if (!hasExpenses)
                {
                    break;
                }

                MonthlyArchive archive = new()
                {
                    Id = Guid.NewGuid(),
                    UserId = user.Id,
                    Month = month,
                    Year = year,
                    Total = finalTotal,
                    ArchivedAt = DateTime.UtcNow,
                    LastUpdatedAt = DateTime.UtcNow
                };

                await _context.MonthlyArchives
                    .AddAsync(
                        archive,
                        cancellationToken);

                await _context.SaveChangesAsync(
                    cancellationToken);

                targetMonth =
                    targetMonth.AddMonths(-1);
            }
        }
    }

    /// <summary>
    /// Recalculates archive total after deletion.
    /// </summary>
    public async Task RecalculateArchiveAsync(
        int userId,
        int year,
        int month,
        CancellationToken cancellationToken)
    {
        MonthlyArchive? archive =
            await _context.MonthlyArchives
                .FirstOrDefaultAsync(
                    x => x.UserId == userId &&
                         x.Year == year &&
                         x.Month == month,
                    cancellationToken);

        if (archive is null)
        {
            return;
        }

        double total =
            await _context.Expenses
                .Where(x =>
                    x.UserId == userId &&
                    x.CreatedAt.Year == year &&
                    x.CreatedAt.Month == month)
                .SumAsync(
                    x => (double)x.Amount,
                    cancellationToken);

        archive.Total =
            Convert.ToDecimal(total);

        archive.LastUpdatedAt =
            DateTime.UtcNow;

        await _context.SaveChangesAsync(
            cancellationToken);
    }
}