
using BHD.Core.DTOs;

namespace BHD.Core.Interfaces
{
    public interface ITransactionRepository
    {
        Task<string> TransferAsync(string fromAccount, string toAccount, decimal amount);

        Task<IEnumerable<TransactionGetDto>> GetTransactionsByAccountNumberAsync(string accountNumber);

    }
}