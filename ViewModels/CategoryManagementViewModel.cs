using LibraryManager.Models;

namespace LibraryManager.ViewModels
{
    public class CategoryManagementViewModel
    {
        // Danh sách cho cột bên trái
        public List<Category> AllCategories { get; set; } = new List<Category>();

        // Danh sách cho cột bên phải (đã lọc)
        public List<CategorySmall> ChildCategories { get; set; } = new List<CategorySmall>();

        // Dùng để highlight mục cha đang được chọn
        public int? ActiveCategoryId { get; set; }

        // Dùng để hiển thị tiêu đề (VD: "Mục con của: Giáo khoa")
        public string? ActiveCategoryName { get; set; }
    }
}