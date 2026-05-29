namespace spendlog_api.Models.DTOs.Auth;

/// <summary>
/// Login request payload.
/// </summary>
public class LoginRequestDto
{
    public string Username { get; set; } = string.Empty;

    public string Password { get; set; } = string.Empty;
}