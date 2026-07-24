using System.ComponentModel.DataAnnotations;

namespace LibraryManager.Models
{
    public class Comment
    {
        public int Id { get; set; }

        [Required]
        public string Content { get; set; }

        public DateTime PostedAt { get; set; } = DateTime.Now;

        // --- Khóa ngoại ---

        // Người đăng (User)
        [Required]
        public string ApplicationUserId { get; set; }
        public ApplicationUser? ApplicationUser { get; set; }

        // Sách được bình luận (Book)
        [Required]
        public int BookId { get; set; }
        public Book? Book { get; set; }
    }
}