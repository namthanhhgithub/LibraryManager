using LibraryManager.Data;
using LibraryManager.Models;
using LibraryManager.Security;
using LibraryManager.ViewModels;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Linq;
using System.Threading.Tasks;

namespace LibraryManager.Controllers
{
    // bao ve toan bo controller nay chi co admin moi vao duoc
    [Authorize(Policy = "AdminOnly")]
    public class AdminController : Controller
    {
        private readonly LibraryDbContext _context;

        public AdminController(LibraryDbContext context)
        {
            _context = context;
        }

        // trang dashboard chinh cua admin
        public async Task<IActionResult> Index()
        {
            var viewModel = new AdminDashboardViewModel();

            // 1. thong ke tong quan
            viewModel.TotalBooks = await _context.Books.CountAsync();
            viewModel.TotalUsers = await _context.Users.CountAsync();
            // 2. tinh tong doanh thu tu phi muon tra va tien phat
            viewModel.TotalRevenue = await _context.Loans
                .SumAsync(l => l.FineAmount + l.LoanFee);

            // 3. dem so luong muon sach dang cho muon
            viewModel.PendingLoans = await _context.Loans
                .CountAsync(l => l.Status == LoanStatus.Borrowed || l.Status == LoanStatus.Overdue);

            // 4. bieu do the loai sach
            var categoryData = await _context.Categories
                .Include(c => c.CategorySmalls)
                .ThenInclude(cs => cs.Books)
                .Select(c => new
                {
                    Label = c.Name,
                    Count = c.CategorySmalls.SelectMany(cs => cs.Books).Count()
                })
                .Where(d => d.Count > 0)
                .OrderByDescending(d => d.Count)
                .ToListAsync();

            viewModel.CategoryChart.Labels = categoryData.Select(d => d.Label).ToList();
            viewModel.CategoryChart.Data = categoryData.Select(d => d.Count).ToList();

            // 5. bieu do top 5 sach duoc thich nhat
            var topLikedBooks = await _context.Books
                .Where(b => b.LikeCount > 0)
                .OrderByDescending(b => b.LikeCount)
                .Take(5)
                .ToListAsync();

            viewModel.TopLikedChart.Labels = topLikedBooks.Select(b => b.Title).ToList();
            viewModel.TopLikedChart.Data = topLikedBooks.Select(b => b.LikeCount).ToList();

            // 6. top 5 sach duoc xem nhieu nhat
            viewModel.TopViewedBooks = await _context.Books
                .Where(b => b.ViewCount > 0)
                .OrderByDescending(b => b.ViewCount)
                .Take(5)
                .ToListAsync();

            // 7. comment moi nhat
            viewModel.RecentComments = await _context.Comments
                .Include(c => c.ApplicationUser)
                .Include(c => c.Book)
                .OrderByDescending(c => c.PostedAt)
                .Take(10)
                .ToListAsync();

            return View(viewModel);
        }

        // 8. xoa binh luan
        [HttpPost]
        public async Task<IActionResult> DeleteComment([FromBody] CommentDeleteRequest request)
        {
            if (request.CommentId == 0)
            {
                return BadRequest(new { success = false, message = "ID bình luận không hợp lệ." });
            }

            var comment = await _context.Comments.FindAsync(request.CommentId);

            if (comment == null)
            {
                return NotFound(new { success = false, message = "Không tìm thấy bình luận này." });
            }

            _context.Comments.Remove(comment);
            await _context.SaveChangesAsync();

            return Ok(new { success = true, message = "Đã xóa bình luận thành công." });
        }
    }
    public class CommentDeleteRequest
    {
        public int CommentId { get; set; }
    }
}
