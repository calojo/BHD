
using System.ComponentModel.DataAnnotations;

namespace BHD.Core.Entities
{
    public class Client {

    [Key]
    public int Id { get; set; }
    public string FullName { get; set; } = string.Empty;
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public ICollection<Account> Accounts { get; set; } = new List<Account>();

    }
}
