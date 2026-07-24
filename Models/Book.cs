using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace LibraryManager.Models
{
    public class Book
    {
        public int Id { get; set; }

        [Required(ErrorMessage = "Tên sách là bắt buộc")]
        [StringLength(255)]
        public string Title { get; set; }

        [StringLength(13, ErrorMessage = "ISBN phải có 10 hoặc 13 ký tự")]
        public string? Isbn { get; set; }
        public string? Publisher { get; set; }
        public string? Summary { get; set; }
        public string? ImagePath { get; set; }
        public string? Location { get; set; }

        [Column(TypeName = "decimal(18,2)")]
        public decimal Price { get; set; } = 0;
        public int StockQuantity { get; set; }
        public int ViewCount { get; set; } = 0;
        public int LikeCount { get; set; } = 0;
        public DateTime DateAdded { get; set; } = DateTime.UtcNow;

        public int CategorySmallId { get; set; }
        public CategorySmall? CategorySmall { get; set; }
        public ICollection<Author> Authors { get; set; } = new List<Author>();
    }
}