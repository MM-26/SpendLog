namespace spendlog_api.Models.DTOs.Auth;

/// <summary>
/// Registration request payload.
/// </summary>
public class RegisterRequestDto
{
    public string Username { get; set; } = string.Empty;

    public string Password { get; set; } = string.Empty;
}