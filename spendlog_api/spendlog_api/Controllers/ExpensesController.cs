using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using spendlog_api.Models.DTOs.Expenses;
using spendlog_api.Services.Interfaces;

namespace spendlog_api.Controllers;

/// <summary>
/// Handles expense endpoints.
/// </summary>
[ApiController]
[Route("api/expenses")]
[Authorize]
public class ExpensesController : ControllerBase
{
    private readonly IExpenseService _expenseService;

    /// <summary>
    /// Initializes the controller.
    /// </summary>
    public ExpensesController(
        IExpenseService expenseService)
    {
        _expenseService = expenseService;
    }

    /// <summary>
    /// Gets current month expenses.
    /// </summary>
    [HttpGet("current-month")]
    [ProducesResponseType<List<ExpenseDto>>(
        StatusCodes.Status200OK)]
    public async Task<IActionResult> GetCurrentMonth(
        CancellationToken cancellationToken)
    {
        int userId = GetCurrentUserId();

        List<ExpenseDto> expenses =
            await _expenseService
                .GetCurrentMonthExpensesAsync(
                    userId,
                    cancellationToken);

        return Ok(expenses);
    }

    /// <summary>
    /// Gets current month total.
    /// </summary>
    [HttpGet("monthly-total")]
    [ProducesResponseType<MonthlyTotalDto>(
        StatusCodes.Status200OK)]
    public async Task<IActionResult> GetMonthlyTotal(
        CancellationToken cancellationToken)
    {
        int userId = GetCurrentUserId();

        MonthlyTotalDto total =
            await _expenseService
                .GetMonthlyTotalAsync(
                    userId,
                    cancellationToken);

        return Ok(total);
    }

    /// <summary>
    /// Creates a new expense.
    /// </summary>
    [HttpPost]
    [ProducesResponseType<ExpenseDto>(
        StatusCodes.Status201Created)]
    [ProducesResponseType(StatusCodes.Status400BadRequest)]
    public async Task<IActionResult> CreateExpense(
        [FromBody] CreateExpenseDto request,
        CancellationToken cancellationToken)
    {
        if (string.IsNullOrWhiteSpace(
                request.Description))
        {
            return BadRequest(new
            {
                message = "Description is required."
            });
        }

        if (request.Description.Trim().Length > 200)
        {
            return BadRequest(new
            {
                message =
                    "Description cannot exceed 200 characters."
            });
        }

        if (request.Amount <= 0)
        {
            return BadRequest(new
            {
                message = "Amount must be greater than 0."
            });
        }

        ExpenseDto expense =
            await _expenseService
                .CreateExpenseAsync(
                    GetCurrentUserId(),
                    request,
                    cancellationToken);

        return StatusCode(
            StatusCodes.Status201Created,
            expense);
    }
    /// <summary>
    /// Updates an expense.
    /// </summary>
    [HttpPut("{id:guid}")]
    [ProducesResponseType<ExpenseDto>(
        StatusCodes.Status200OK)]
    [ProducesResponseType(
        StatusCodes.Status400BadRequest)]
    [ProducesResponseType(
        StatusCodes.Status404NotFound)]
    public async Task<IActionResult> UpdateExpense(
        Guid id,
        [FromBody] UpdateExpenseDto request,
        CancellationToken cancellationToken)
    {
        if (string.IsNullOrWhiteSpace(
                request.Description))
        {
            return BadRequest(new
            {
                message = "Description is required."
            });
        }

        if (request.Description.Trim().Length > 200)
        {
            return BadRequest(new
            {
                message =
                    "Description cannot exceed 200 characters."
            });
        }

        if (request.Amount <= 0)
        {
            return BadRequest(new
            {
                message = "Amount must be greater than 0."
            });
        }

        ExpenseDto? updatedExpense =
            await _expenseService
                .UpdateExpenseAsync(
                    GetCurrentUserId(),
                    id,
                    request,
                    cancellationToken);

        if (updatedExpense is null)
        {
            return NotFound();
        }

        return Ok(updatedExpense);
    }
    /// <summary>
    /// Deletes an expense.
    /// </summary>
    [HttpDelete("{id:guid}")]
    [ProducesResponseType(
        StatusCodes.Status204NoContent)]
    [ProducesResponseType(
        StatusCodes.Status404NotFound)]
    public async Task<IActionResult> DeleteExpense(
        Guid id,
        CancellationToken cancellationToken)
    {
        bool deleted =
            await _expenseService
                .DeleteExpenseAsync(
                    GetCurrentUserId(),
                    id,
                    cancellationToken);

        if (!deleted)
        {
            return NotFound();
        }

        return NoContent();
    }

    /// <summary>
    /// Gets current authenticated user ID from JWT.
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