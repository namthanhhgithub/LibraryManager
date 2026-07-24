using LibraryManager.Models;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using System.Threading.Tasks;

namespace LibraryManager.Security
{
    // Đây là nơi chứa logic kiểm tra
    public class AdminHandler : AuthorizationHandler<AdminRequirement>
    {
        private readonly UserManager<ApplicationUser> _userManager;

        // Dùng UserManager để lấy thông tin User từ DB
        public AdminHandler(UserManager<ApplicationUser> userManager)
        {
            _userManager = userManager;
        }

        protected override async Task HandleRequirementAsync(
            AuthorizationHandlerContext context,
            AdminRequirement requirement)
        {
            // Lấy thông tin user đang đăng nhập
            var user = await _userManager.GetUserAsync(context.User);

            // Nếu user không tồn tại (chưa đăng nhập) hoặc cờ isAdmin là false
            if (user == null || !user.isAdmin)
            {
                context.Fail(); // Đánh dấu là THẤT BẠI
            }
            else
            {
                context.Succeed(requirement); // Đánh dấu là THÀNH CÔNG
            }
        }
    }
}