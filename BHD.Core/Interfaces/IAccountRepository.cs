using BHD.Core.Entities;
using BHD.Core.DTOs;


namespace BHD.Core.Interfaces
{
    public interface IAccountRepository
    {
        Task<IEnumerable<AccountGetDTO>> GetAllAccounts();
        Task UpdateAsync(Account account);
        Task SaveChangesAsync();
    }
}
