namespace BHD.Core.DTOs;
public class TransactionCreateDto
{
    public string FromAccountNumber { get; set; } = null!;
    public string ToAccountNumber { get; set; } = null!;
    public decimal Amount { get; set; }
}


public class TransactionGetDto
{
    public decimal Amount { get; set; }
    public string Description { get; set; } = string.Empty;
    public string TransactionType { get; set; } = string.Empty;
    public DateTime Date { get; set; }
    public required string FromAccountNumber { get; set; } = string.Empty;
    public required string ToAccountNumber { get; set; } = string.Empty;
}