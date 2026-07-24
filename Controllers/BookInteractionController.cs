using LibraryManager.Data;
using LibraryManager.Models;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Security.Claims;
using System.Threading.Tasks;

namespace LibraryManager.Controllers
{
    [Authorize] // bat buộc đăng nhập mới được tương tác
    [ApiController] // api controller
    [Route("api/interactions")] // Đường dẫn chung
    public class BookInteractionController : ControllerBase
    {
        private readonly LibraryDbContext _context;
        private readonly UserManager<ApplicationUser> _userManager;

        public BookInteractionController(LibraryDbContext context, UserManager<ApplicationUser> userManager)
        {
            _context = context;
            _userManager = userManager;
        }

        // POST: /api/interactions/like
        [HttpPost("like")]
        public async Task<IActionResult> ToggleLike([FromBody] InteractionRequest request)
        {
            var userId = User.FindFirstValue(ClaimTypes.NameIdentifier);
            var book = await _context.Books.FindAsync(request.BookId);
            if (book == null) return NotFound("Không tìm thấy sách.");

            var existingLike = await _context.BookLikes
                .FirstOrDefaultAsync(l => l.BookId == request.BookId && l.ApplicationUserId == userId);

            if (existingLike != null)
            {
                // Đã like -> Bỏ like (Unlike)
                _context.BookLikes.Remove(existingLike);
                book.LikeCount = Math.Max(0, book.LikeCount - 1);
                await _context.SaveChangesAsync();
                return Ok(new { liked = false, likeCount = book.LikeCount });
            }
            else
            {
                // Chưa like -> Thêm like
                _context.BookLikes.Add(new BookLike { ApplicationUserId = userId, BookId = request.BookId });
                book.LikeCount++;
                await _context.SaveChangesAsync();
                return Ok(new { liked = true, likeCount = book.LikeCount });
            }
        }

        // POST: /api/interactions/comment
        [HttpPost("comment")]
        public async Task<IActionResult> PostComment([FromBody] InteractionRequest request)
        {
            if (string.IsNullOrWhiteSpace(request.Content))
            {
                return BadRequest(new { message = "Nội dung bình luận không được để trống." });
            }

            var userId = User.FindFirstValue(ClaimTypes.NameIdentifier);
            var user = await _userManager.FindByIdAsync(userId); // Lấy thông tin user (tên)

            var comment = new Comment
            {
                ApplicationUserId = userId,
                BookId = request.BookId,
                Content = request.Content, // (Cần xử lý XSS/HTML encode ở đây)
                PostedAt = DateTime.Now
            };

            _context.Comments.Add(comment);
            await _context.SaveChangesAsync();

            // Trả về dữ liệu để JS thêm vào danh sách ngay lập tức
            return Ok(new
            {
                id = comment.Id,
                content = comment.Content,
                postedAt = comment.PostedAt.ToString("HH:mm dd/MM/yyyy"),
                userName = user.UserName // Tên người đăng
            });
        }
    }

    // Class nhận dữ liệu từ AJAX
    public class InteractionRequest
    {
        public int BookId { get; set; }
        public string? Content { get; set; }
    }
}