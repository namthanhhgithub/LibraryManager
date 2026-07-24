using LibraryManager.Models;

namespace LibraryManager.ViewModels
{
    // Dùng để giữ dữ liệu cho các biểu đồ
    public class ChartData
    {
        public List<string> Labels { get; set; } = new List<string>();
        public List<int> Data { get; set; } = new List<int>();
    }

    public class AdminDashboardViewModel
    {
        // Thẻ thống kê
        public int TotalBooks { get; set; }
        public int TotalUsers { get; set; }
        public decimal TotalRevenue { get; set; } // (Tạm thời là tiền phạt)
        public int PendingLoans { get; set; }

        // Dữ liệu cho các Biểu đồ
        public ChartData CategoryChart { get; set; } = new ChartData();
        public ChartData TopLikedChart { get; set; } = new ChartData();

        // Dữ liệu cho các Bảng/Feed
        public List<Book> TopViewedBooks { get; set; } = new List<Book>();
        public List<Comment> RecentComments { get; set; } = new List<Comment>();
    }
}