using BHD.Core.Interfaces;
using BHD.Core.DTOs;
using Microsoft.AspNetCore.Mvc;

namespace BHD.Controllers
{
    public class TransactionsController : Controller
    {
        private readonly ITransactionRepository _repo;

        public TransactionsController(ITransactionRepository repo)
        {
            _repo = repo;
        }

        [HttpGet("Transactions/{accountNumber}")]
        public async Task<IActionResult> GetAccountByAccountNumber(string accountNumber)
        {
          try
            {
            
            var transactionsDTO = await _repo.GetTransactionsByAccountNumberAsync(accountNumber);

            if (transactionsDTO == null)
                return NotFound(new { message = "Cuenta no encontrada o no tiene transacciones." });

            if (!transactionsDTO.Any())
                return Ok(new { message = "No se encontraron transacciones para esta cuenta.", transactions = new List<object>() });

            return Ok(transactionsDTO);
           }            
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Ocurrió un error interno.", error = ex.Message });
            }
        }

        [HttpPost("Transaction")]
        public async Task<IActionResult> TransferBalance([FromBody] TransactionCreateDto request)
        {        
            var result = await _repo.TransferAsync(request.FromAccountNumber, request.ToAccountNumber, request.Amount);
            return Ok(new { message = result });
        }

    }
}
