using spendlog_api.Models.DTOs.Auth;

namespace spendlog_api.Services.Interfaces;

/// <summary>
/// Handles authentication operations.
/// </summary>
public interface IAuthService
{
    /// <summary>
    /// Registers a new user.
    /// </summary>
    Task<LoginResponseDto> RegisterAsync(
        RegisterRequestDto request,
        CancellationToken cancellationToken);

    /// <summary>
    /// Authenticates a user.
    /// </summary>
    Task<LoginResponseDto?> LoginAsync(
        LoginRequestDto request,
        CancellationToken cancellationToken);
}