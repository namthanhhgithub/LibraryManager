using Microsoft.AspNetCore.Identity;
using System.ComponentModel.DataAnnotations.Schema;

namespace LibraryManager.Models
{
    public class ApplicationUser : IdentityUser
    {
        [Column(TypeName = "decimal(18,2)")]
        public decimal Balance { get; set; } = 0;
        public bool isAdmin { get; set; } = false;
    }
}