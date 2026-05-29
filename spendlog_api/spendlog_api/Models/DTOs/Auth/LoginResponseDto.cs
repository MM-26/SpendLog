namespace spendlog_api.Models.DTOs.Auth;

/// <summary>
/// Authentication response payload.
/// </summary>
public class LoginResponseDto
{
    public string Token { get; set; } = string.Empty;

    public DateTime ExpiresAt { get; set; }
}