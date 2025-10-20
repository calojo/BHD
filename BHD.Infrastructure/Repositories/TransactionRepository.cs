using BHD.Core.DTOs;
using BHD.Core.Entities;
using BHD.Core.Interfaces;
using BHD.Infrastructure.Data;
using Microsoft.EntityFrameworkCore;

namespace BHD.Infrastructure.Repositories
{
    public class TransactionRepository : ITransactionRepository
    {

        private readonly BankDbContext _context;

        public TransactionRepository(BankDbContext context)
        {
            _context = context;
        }

        public async Task<IEnumerable<TransactionGetDto>> GetTransactionsByAccountNumberAsync(string accountNumber)
        {
            try
            {   
                var AccountId = await _context.Accounts
                .Where(a => a.AccountNumber == accountNumber)
                .Select(a => a.Id)
                .FirstOrDefaultAsync();

            if (AccountId == 0)
                return Enumerable.Empty<TransactionGetDto>();

            return await _context.Transactions
                .Where(t => t.AccountId == AccountId)
                .OrderByDescending(t => t.Date)
                .Select(t => new TransactionGetDto
                { 
                    Amount = t.Amount,
                    Description = t.Description,
                    TransactionType = t.TransactionType,
                    Date = t.Date,
                    FromAccountNumber = t.FromAccountNumber ?? string.Empty,
                    ToAccountNumber = t.ToAccountNumber ?? string.Empty
                })
                .AsNoTracking()
                .ToListAsync();
        }
            catch (Exception ex)
            {
                throw new Exception("Error inesperado en GetTransactionsByAccountNumberAsync.", ex);
            }
        }


        public async Task<string> TransferAsync(string fromAccount, string toAccount, decimal amount)
        {
            try
            {

            if (amount <= 0)
                return "El monto debe ser mayor a cero";

            var source = await _context.Accounts
                .Where(t => t.AccountNumber == fromAccount)
                .FirstOrDefaultAsync();

            var target = await  _context.Accounts
                .Where(t => t.AccountNumber == toAccount)
                .FirstOrDefaultAsync();

            if (source == null || target == null)
                return "Una de las cuentas no existe";

            if (source == target )
                return "Esta transfiriendo a la misma cuenta";

            if (source.Balance < amount)
                return "Fondos insuficientes";

            source.Balance -= amount;
            target.Balance += amount;

            //  Guardar transacción en origen 
            _context.Transactions.Add(new Transaction
            {
                AccountId = source.Id,
                Amount = amount,
                Description = $"Transferencia a {toAccount}",
                TransactionType = "DEBIT",
                FromAccountNumber = fromAccount,
                ToAccountNumber = toAccount
            });

            // Guardar transacción en destino 
            _context.Transactions.Add(new Transaction
            {
                AccountId = target.Id,
                Amount = amount,
                Description = $"Transferencia desde {fromAccount}",
                TransactionType = "CREDIT",
                FromAccountNumber = fromAccount,
                ToAccountNumber = toAccount
            });

            await _context.SaveChangesAsync();

            return "Transferencia exitosa";

            }
            catch (Exception ex)
            {
                throw new Exception("Error inesperado en TransferAsync.", ex);
            }
        }

    }
}
