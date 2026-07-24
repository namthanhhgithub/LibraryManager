using LibraryManager.Models;

namespace LibraryManager.ViewModels
{
    public class HomeViewModel
    {
        public List<Book> Books { get; set; } = new List<Book>();
        public List<Category> Categories { get; set; } = new List<Category>();
        public int? CurrentCategoryId { get; set; }
        public int? CurrentCategorySmallId { get; set; }
        public List<Book> RecommendedBooks { get; set; } = new List<Book>();
        public List<Book> NewBooks { get; set; } = new List<Book>();
        public bool HasSearch { get; set; } = false;

        // --- THÊM 3 THUỘC TÍNH NÀY ---
        public string? ActiveCategoryName { get; set; }
        public string? ActiveCategorySmallName { get; set; }
        public string? ActiveCategoryParentName { get; set; }
    }
}