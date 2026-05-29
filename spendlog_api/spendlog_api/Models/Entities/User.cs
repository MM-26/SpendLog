namespace spendlog_api.Models.Entities
{
    /// Represents an application user.
    public class User
    {
        public int Id { get; set; }
        public string Username { get; set; } = string.Empty;
        public string PasswordHash { get; set; } = string.Empty;
        public DateTime CreatedAt { get; set; }
        public ICollection<Expense> Expenses { get; set; } = [];
        public ICollection<MonthlyArchive> MonthlyArchives { get; set; } = [];
    }
}
