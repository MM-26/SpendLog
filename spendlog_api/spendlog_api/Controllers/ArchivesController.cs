using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using spendlog_api.Models.DTOs.Archives;
using spendlog_api.Models.DTOs.Expenses;
using spendlog_api.Services.Interfaces;

namespace spendlog_api.Controllers;

/// <summary>
/// Handles archive endpoints.
/// </summary>
[ApiController]
[Route("api/archives")]
[Authorize]
public class ArchivesController : ControllerBase
{
    private readonly IArchiveService _archiveService;

    /// <summary>
    /// Initializes the controller.
    /// </summary>
    public ArchivesController(
        IArchiveService archiveService)
    {
        _archiveService = archiveService;
    }

    /// <summary>
    /// Gets all monthly archives.
    /// </summary>
    [HttpGet]
    [ProducesResponseType<List<MonthlyArchiveDto>>(
        StatusCodes.Status200OK)]
    public async Task<IActionResult> GetArchives(
        CancellationToken cancellationToken)
    {
        List<MonthlyArchiveDto> archives =
            await _archiveService
                .GetArchivesAsync(
                    GetCurrentUserId(),
                    cancellationToken);

        return Ok(archives);
    }

    /// <summary>
    /// Gets expenses for an archived month.
    /// </summary>
    [HttpGet("{year:int}/{month:int}/expenses")]
    [ProducesResponseType<List<ExpenseDto>>(
        StatusCodes.Status200OK)]
    [ProducesResponseType(
        StatusCodes.Status404NotFound)]
    public async Task<IActionResult>
        GetArchiveExpenses(
            int year,
            int month,
            CancellationToken cancellationToken)
    {
        List<ExpenseDto> expenses =
            await _archiveService
                .GetArchiveExpensesAsync(
                    GetCurrentUserId(),
                    year,
                    month,
                    cancellationToken);

        if (expenses.Count == 0)
        {
            return NotFound();
        }

        return Ok(expenses);
    }

    /// <summary>
    /// Gets current authenticated user ID.
    /// </summary>
    private int GetCurrentUserId()
    {
        string? userIdClaim =
            User.FindFirstValue(
                ClaimTypes.NameIdentifier);

        if (!int.TryParse(
                userIdClaim,
                out int userId))
        {
            throw new UnauthorizedAccessException(
                "Invalid user token.");
        }

        return userId;
    }
}