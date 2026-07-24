using System;
using System.ComponentModel.DataAnnotations;

namespace LibraryManager.Models
{
    public class Loan
    {
        public int Id { get; set; }

        // Khóa ngoại tới Sách
        [Required]
        public int BookId { get; set; }
        public Book Book { get; set; }

        // Khóa ngoại tới Người mượn
        [Required]
        public string ApplicationUserId { get; set; }
        public ApplicationUser ApplicationUser { get; set; }

        [Required]
        public DateTime LoanDate { get; set; } // Ngày mượn

        [Required]
        public DateTime DueDate { get; set; } // Ngày hẹn trả

        public DateTime? ReturnDate { get; set; } // Ngày trả thực tế (nullable)

        [Required]
        public LoanStatus Status { get; set; } // Dùng Enum

        public decimal FineAmount { get; set; } = 0; // Tiền phạt

        public bool IsRenewed { get; set; } = false; // Đã gia hạn chưa?

        public decimal LoanFee { get; set; } = 0; // Phí mượn (lưu lại giá trị lúc mượn)
        [MaxLength(500)]
        public string? Reason { get; set; } // Lý do phạt (hoặc không)
    }
}