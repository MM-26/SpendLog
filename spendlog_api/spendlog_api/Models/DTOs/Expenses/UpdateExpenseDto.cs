namespace spendlog_api.Models.DTOs.Expenses
{
    public class UpdateExpenseDto
    {
        public string Description { get; set; }
       = string.Empty;
        public decimal Amount { get; set; }
    }
}
