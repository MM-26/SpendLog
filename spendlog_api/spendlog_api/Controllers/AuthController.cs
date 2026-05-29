using Microsoft.AspNetCore.Mvc;
using spendlog_api.Models.DTOs.Auth;
using spendlog_api.Services.Interfaces;

namespace spendlog_api.Controllers;

/// <summary>
/// Handles authentication endpoints.
/// </summary>
[ApiController]
[Route("api/auth")]
public class AuthController : ControllerBase
{
    private readonly IAuthService _authService;

    /// <summary>
    /// Initializes the controller.
    /// </summary>
    public AuthController(IAuthService authService)
    {
        _authService = authService;
    }

    /// <summary>
    /// Registers a new user.
    /// </summary>
    [HttpPost("register")]
    [ProducesResponseType<LoginResponseDto>(
        StatusCodes.Status201Created)]
    [ProducesResponseType(StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status409Conflict)]
    public async Task<IActionResult> Register(
        [FromBody] RegisterRequestDto request,
        CancellationToken cancellationToken)
    {
        if (request.Username.Trim().Length < 3)
        {
            return BadRequest(new
            {
                message = "Username must be at least 3 characters."
            });
        }

        if (request.Password.Length < 3)
        {
            return BadRequest(new
            {
                message = "Password must be at least 3 characters."
            });
        }

        try
        {
            LoginResponseDto response =
                await _authService.RegisterAsync(
                    request,
                    cancellationToken);

            return StatusCode(
                StatusCodes.Status201Created,
                response);
        }
        catch (InvalidOperationException)
        {
            return Conflict(new
            {
                message = "Username already taken"
            });
        }
    }

    /// <summary>
    /// Logs in a user.
    /// </summary>
    [HttpPost("login")]
    [ProducesResponseType<LoginResponseDto>(
        StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> Login(
        [FromBody] LoginRequestDto request,
        CancellationToken cancellationToken)
    {
        LoginResponseDto? response =
            await _authService.LoginAsync(
                request,
                cancellationToken);

        if (response is null)
        {
            return Unauthorized(new
            {
                message = "Invalid credentials"
            });
        }

        return Ok(response);
    }
}