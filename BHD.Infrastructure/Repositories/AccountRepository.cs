
using BHD.Infrastructure.Data;
using BHD.Core.Entities;
using BHD.Core.DTOs;
using BHD.Core.Interfaces;
using Microsoft.EntityFrameworkCore;

namespace BHD.Infrastructure.Repositories;

public class AccountRepository : IAccountRepository
{
    private readonly BankDbContext _context;

    public AccountRepository(BankDbContext context)
    {
        _context = context;
    }

    public async Task<IEnumerable<AccountGetDTO>> GetAllAccounts() {  
    return await _context.Accounts
            .Include(a => a.Client)
            .Select(a => new AccountGetDTO
            {
                ClientName = a.Client.FullName,
                AccountNumber = a.AccountNumber,
                Balance = a.Balance,
                CreatedAt = a.CreatedAt
            })
            .AsNoTracking()
            .ToListAsync();
    }

    public async Task UpdateAsync(Account account)
    {
        _context.Accounts.Update(account);
        await _context.SaveChangesAsync();
    }

    public async Task SaveChangesAsync() => await _context.SaveChangesAsync();
}

    
