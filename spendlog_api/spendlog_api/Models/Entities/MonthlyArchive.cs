namespace spendlog_api.Models.Entities
{
    public class MonthlyArchive
    {
        public Guid Id { get; set; }
        public int UserId { get; set; }
        public int Month { get; set; }
        public int Year { get; set; }
        public decimal Total { get; set; }
        public DateTime ArchivedAt { get; set; }
        public DateTime LastUpdatedAt { get; set; }
        public User User { get; set; } = null!;
    }
}