using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Text;
using System.Text.Json.Serialization;
using System.Threading.Tasks;

namespace BHD.Core.Entities
{
    public class Transaction
    {
        [Key]
        public int Id { get; set; }

        [ForeignKey("Account")]
        public int AccountId { get; set; }
        public Account? Account { get; set; }

        public DateTime Date { get; set; } = DateTime.Now;

        [MaxLength(200)]
        public string Description { get; set; } = string.Empty;

        [Column(TypeName = "decimal(18,2)")]
        public decimal Amount { get; set; }

        [MaxLength(10)]
        public string TransactionType { get; set; } = string.Empty; // CREDIT | DEBIT

        [MaxLength(20)]
        public string? FromAccountNumber { get; set; }

        [MaxLength(20)]
        public string? ToAccountNumber { get; set; }
    }
}
