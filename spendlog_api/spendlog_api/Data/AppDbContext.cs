using Microsoft.EntityFrameworkCore;
using spendlog_api.Models.Entities;

namespace spendlog_api.Data;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options)
        : base(options)
    {
    }

    public DbSet<User> Users => Set<User>();

    public DbSet<Expense> Expenses => Set<Expense>();

    public DbSet<MonthlyArchive> MonthlyArchives => Set<MonthlyArchive>();

    /// <summary>
    /// Configures database entity mappings and constraints.
    /// </summary>
    /// <param name="modelBuilder">EF model builder.</param>
    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        ConfigureUser(modelBuilder);

        ConfigureExpense(modelBuilder);

        ConfigureMonthlyArchive(modelBuilder);
    }

    /// <summary>
    /// Configures User entity.
    /// </summary>
    private static void ConfigureUser(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<User>(entity =>
        {
            entity.HasKey(x => x.Id);

            entity.Property(x => x.Username)
                .IsRequired()
                .HasMaxLength(50);

            entity.HasIndex(x => x.Username)
                .IsUnique();

            entity.Property(x => x.PasswordHash)
                .IsRequired()
                .HasMaxLength(255);

            entity.Property(x => x.CreatedAt)
                .IsRequired();
        });
    }

    /// <summary>
    /// Configures Expense entity.
    /// </summary>
    private static void ConfigureExpense(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Expense>(entity =>
        {
            entity.HasKey(x => x.Id);

            entity.Property(x => x.Description)
                .IsRequired()
                .HasMaxLength(200);

            entity.Property(x => x.Amount)
                .HasColumnType("decimal(18,2)");

            entity.ToTable(x =>
            {
                x.HasCheckConstraint(
                    "CK_Expenses_Amount",
                    "[Amount] > 0");
            });

            entity.Property(x => x.CreatedAt)
                .IsRequired();

            entity.HasOne(x => x.User)
                .WithMany(x => x.Expenses)
                .HasForeignKey(x => x.UserId)
                .OnDelete(DeleteBehavior.Cascade);
        });
    }

    /// <summary>
    /// Configures MonthlyArchive entity.
    /// </summary>
    private static void ConfigureMonthlyArchive(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<MonthlyArchive>(entity =>
        {
            entity.HasKey(x => x.Id);

            entity.Property(x => x.Total)
                .HasColumnType("decimal(18,2)");

            entity.Property(x => x.Month)
                .IsRequired();

            entity.Property(x => x.Year)
                .IsRequired();

            entity.Property(x => x.ArchivedAt)
                .IsRequired();

            entity.Property(x => x.LastUpdatedAt)
                .IsRequired();

            entity.ToTable(x =>
            {
                x.HasCheckConstraint(
                    "CK_MonthlyArchives_Month",
                    "[Month] BETWEEN 1 AND 12");
            });

            entity.HasIndex(x => new
            {
                x.UserId,
                x.Month,
                x.Year
            }).IsUnique();

            entity.HasOne(x => x.User)
                .WithMany(x => x.MonthlyArchives)
                .HasForeignKey(x => x.UserId)
                .OnDelete(DeleteBehavior.Cascade);
        });
    }
}