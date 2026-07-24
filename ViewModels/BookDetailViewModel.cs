using LibraryManager.Models;
using System.Collections.Generic;

namespace LibraryManager.ViewModels
{
    // ViewModel này giữ dữ liệu cho trang Details (giống HomeViewModel)
    public class BookDetailViewModel
    {
        public Book? Book { get; set; } // Sách chi tiết
        public List<Category> Categories { get; set; } = new List<Category>(); // Sidebar trái
        public List<Book> RecommendedBooks { get; set; } = new List<Book>(); // Sidebar phải
        public bool IsAdmin { get; set; } = false; // Cờ Admin
        public List<Comment> Comments { get; set; } = new List<Comment>();
        public bool UserHasLiked { get; set; } = false;
    }
}