using BCrypt.Net;
using Microsoft.EntityFrameworkCore;
using spendlog_api.Models.Entities;

namespace spendlog_api.Data;

/// <summary>
/// Seeds initial application data.
/// </summary>
public static class DbSeeder
{
    /// <summary>
    /// Seeds the default admin user if no users exist.
    /// </summary>
    /// <param name="serviceProvider">Application service provider.</param>
    public static async Task SeedAsync(IServiceProvider serviceProvider)
    {
        using IServiceScope scope = serviceProvider.CreateScope();

        AppDbContext context = scope.ServiceProvider
            .GetRequiredService<AppDbContext>();

        await context.Database.MigrateAsync();

        bool hasUsers = await context.Users.AnyAsync();

        if (hasUsers)
        {
            return;
        }

        User adminUser = new()
        {
            Username = "admin",
            PasswordHash = BCrypt.Net.BCrypt.HashPassword("SpendLog@2025"),
            CreatedAt = DateTime.UtcNow
        };

        await context.Users.AddAsync(adminUser);

        await context.SaveChangesAsync();
    }
}