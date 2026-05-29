using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using BCrypt.Net;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Options;
using Microsoft.IdentityModel.Tokens;
using spendlog_api.Data;
using spendlog_api.Models.Configuration;
using spendlog_api.Models.DTOs.Auth;
using spendlog_api.Models.Entities;
using spendlog_api.Services.Interfaces;

namespace spendlog_api.Services;

/// <summary>
/// Handles authentication logic.
/// </summary>
public class AuthService : IAuthService
{
    private readonly AppDbContext _context;

    private readonly JwtSettings _jwtSettings;

    /// <summary>
    /// Initializes the auth service.
    /// </summary>
    public AuthService(
        AppDbContext context,
        IOptions<JwtSettings> jwtOptions)
    {
        _context = context;

        _jwtSettings = jwtOptions.Value;
    }

    /// <summary>
    /// Registers a new user.
    /// </summary>
    public async Task<LoginResponseDto> RegisterAsync(
        RegisterRequestDto request,
        CancellationToken cancellationToken)
    {
        string normalizedUsername = request.Username.Trim();

        bool usernameExists = await _context.Users
            .AnyAsync(
                x => x.Username.ToLower() ==
                     normalizedUsername.ToLower(),
                cancellationToken);

        if (usernameExists)
        {
            throw new InvalidOperationException(
                "Username already taken");
        }

        User user = new()
        {
            Username = normalizedUsername,
            PasswordHash = BCrypt.Net.BCrypt.HashPassword(
                request.Password),
            CreatedAt = DateTime.UtcNow
        };

        await _context.Users.AddAsync(user, cancellationToken);

        await _context.SaveChangesAsync(cancellationToken);

        return GenerateJwtToken(user);
    }

    /// <summary>
    /// Logs in an existing user.
    /// </summary>
    public async Task<LoginResponseDto?> LoginAsync(
        LoginRequestDto request,
        CancellationToken cancellationToken)
    {
        string normalizedUsername = request.Username.Trim();

        User? user = await _context.Users
            .FirstOrDefaultAsync(
                x => x.Username.ToLower() ==
                     normalizedUsername.ToLower(),
                cancellationToken);

        if (user is null)
        {
            return null;
        }

        bool passwordValid = BCrypt.Net.BCrypt.Verify(
            request.Password,
            user.PasswordHash);

        if (!passwordValid)
        {
            return null;
        }

        return GenerateJwtToken(user);
    }

    /// <summary>
    /// Generates JWT token for a user.
    /// </summary>
    private LoginResponseDto GenerateJwtToken(User user)
    {
        DateTime expiresAt = DateTime.UtcNow.AddDays(
            _jwtSettings.ExpiryDays);

        Claim[] claims =
        [
            new Claim(
                ClaimTypes.NameIdentifier,
                user.Id.ToString()),

            new Claim(
                ClaimTypes.Name,
                user.Username)
        ];

        SymmetricSecurityKey securityKey = new(
            Encoding.UTF8.GetBytes(
                _jwtSettings.Secret));

        SigningCredentials credentials = new(
            securityKey,
            SecurityAlgorithms.HmacSha256);

        JwtSecurityToken token = new(
            issuer: _jwtSettings.Issuer,
            audience: _jwtSettings.Audience,
            claims: claims,
            expires: expiresAt,
            signingCredentials: credentials);

        string tokenValue = new JwtSecurityTokenHandler()
            .WriteToken(token);

        return new LoginResponseDto
        {
            Token = tokenValue,
            ExpiresAt = expiresAt
        };
    }
}