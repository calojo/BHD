
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace BHD.Core.Entities
{
    public class Account
    {
        [Key]
        public int Id { get; set; }
        public string AccountNumber { get; set; } =  string.Empty;
        [ForeignKey("Client")]
        public int ClientId { get; set; }
        public Client Client { get; set; } = null!;
        public decimal Balance { get; set; } 
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
        
    }
}
