using LibraryManager.Data;
using LibraryManager.Models;
using LibraryManager.Services;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Security.Claims;
using System.Threading.Tasks;
using Microsoft.Extensions.Logging;
using System.Linq;

namespace LibraryManager.Controllers
{
    [Authorize(Policy = "AdminOnly")]
    public class UsersController : Controller
    {
        private readonly LibraryDbContext _context;
        private readonly UserManager<ApplicationUser> _userManager;
        private readonly IUserCascadeDeletionService _deletionService;
        private readonly ILogger<UsersController> _logger;

        public UsersController(
            LibraryDbContext context,
            UserManager<ApplicationUser> userManager,
            IUserCascadeDeletionService deletionService,
            ILogger<UsersController> logger)
        {
            _context = context;
            _userManager = userManager;
            _deletionService = deletionService;
            _logger = logger;
        }

        public async Task<IActionResult> Index()
        {
            var users = await _userManager.Users.OrderBy(u => u.UserName).ToListAsync();
            return View(users);
        }

        public class AdminToggleRequest
        {
            public string UserId { get; set; }
            public bool IsAdmin { get; set; }
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> ToggleAdminStatus([FromForm] AdminToggleRequest request)
        {
            if (string.IsNullOrEmpty(request.UserId))
                return BadRequest(new { success = false, message = "Thiếu User ID." });

            var currentUserId = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (currentUserId == request.UserId && !request.IsAdmin)
                return BadRequest(new { success = false, message = "Bạn không thể tự xóa quyền Admin của chính mình." });

            var user = await _userManager.FindByIdAsync(request.UserId);
            if (user == null)
                return NotFound(new { success = false, message = "Không tìm thấy người dùng." });

            user.isAdmin = request.IsAdmin;
            var result = await _userManager.UpdateAsync(user);

            if (result.Succeeded)
                return Ok(new { success = true, message = "Cập nhật quyền thành công." });

            return BadRequest(new
            {
                success = false,
                message = "Lỗi khi cập nhật.",
                errors = result.Errors.Select(e => e.Description)
            });
        }
        public class DeleteUserRequest
        {
            public string UserId { get; set; }
            public int DelaySeconds { get; set; } = 3;
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteUser([FromForm] DeleteUserRequest request)
        {
            if (string.IsNullOrEmpty(request.UserId))
                return BadRequest(new { success = false, message = "Thiếu User ID." });

            var currentUserId = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (currentUserId == request.UserId)
                return BadRequest(new { success = false, message = "Bạn không thể tự xóa tài khoản của chính mình." });

            var user = await _userManager.FindByIdAsync(request.UserId);
            if (user == null)
                return NotFound(new { success = false, message = "Không tìm thấy người dùng." });

            if (user.isAdmin)       
            {
                var otherAdmins = await _userManager.Users.CountAsync(u => u.isAdmin && u.Id != user.Id);
                if (otherAdmins == 0)
                    return BadRequest(new { success = false, message = "Không thể xóa admin cuối cùng." });
            }

            // Lên lịch xóa
            var delay = TimeSpan.FromSeconds(Math.Clamp(request.DelaySeconds, 1, 30));
            await _deletionService.ScheduleCascadeDeleteAsync(request.UserId, delay);

            return Ok(new
            {
                success = true,
                message = $"Đang tiến hành xóa user. Sẽ hoàn tất sau khoảng {delay.TotalSeconds} giây.",
                scheduled = true
            });
        }
    }
}