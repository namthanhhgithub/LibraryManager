using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace LibraryManager.Models
{
    public class ChatMessage
    {
        public int Id { get; set; }

        [Required]
        public string Content { get; set; }

        public DateTime Timestamp { get; set; } = DateTime.Now;

        // Khóa ngoại Người gửi
        [Required]
        public string ApplicationUserId { get; set; }
        public ApplicationUser? ApplicationUser { get; set; }

        // Khóa ngoại cho tin nhắn Reply (cho phép null)
        public int? ReplyToMessageId { get; set; }
        [ForeignKey("ReplyToMessageId")]
        public ChatMessage? ReplyToMessage { get; set; }
    }
}