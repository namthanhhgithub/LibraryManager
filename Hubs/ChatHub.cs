using LibraryManager.Data;
using LibraryManager.Models;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.SignalR;
using Microsoft.EntityFrameworkCore;
using System.Security.Claims;

namespace LibraryManager.Hubs
{
    [Authorize] // Chỉ người dùng đã đăng nhập mới được chat
    public class ChatHub : Hub
    {
        private readonly LibraryDbContext _context;

        public ChatHub(LibraryDbContext context)
        {
            _context = context;
        }

        // 1. Khi người dùng GỬI tin nhắn
        public async Task SendPublicMessage(string message, int? replyToId)
        {
            var userId = Context.User.FindFirstValue(ClaimTypes.NameIdentifier);
            var userName = Context.User.Identity.Name;

            // 1. Lưu tin nhắn vào Database
            var chatMessage = new ChatMessage
            {
                Content = message,
                ApplicationUserId = userId,
                Timestamp = DateTime.Now,
                ReplyToMessageId = replyToId
            };

            _context.ChatMessages.Add(chatMessage);
            await _context.SaveChangesAsync();

            // Lấy thông tin tin nhắn được reply (nếu có)
            string repliedToUser = null;
            string repliedText = null;

            if (replyToId.HasValue)
            {
                var repliedMsg = await _context.ChatMessages
                    .Include(m => m.ApplicationUser)
                    .FirstOrDefaultAsync(m => m.Id == replyToId.Value);
                if (repliedMsg != null)
                {
                    repliedToUser = repliedMsg.ApplicationUser.UserName;
                    repliedText = repliedMsg.Content;
                }
            }

            // 2. Gửi (Broadcast) tin nhắn đến TẤT CẢ người dùng
            await Clients.All.SendAsync(
                "ReceivePublicMessage",
                chatMessage.Id,
                userId,
                userName,
                message,
                chatMessage.Timestamp.ToString("HH:mm dd/MM/yy"),
                repliedToUser,
                repliedText
            );
        }

        // 2. Khi người dùng XÓA tin nhắn
        public async Task DeleteMessage(int messageId)
        {
            var userId = Context.User.FindFirstValue(ClaimTypes.NameIdentifier);

            var message = await _context.ChatMessages
                .Include(m => m.ApplicationUser)
                .FirstOrDefaultAsync(m => m.Id == messageId);

            if (message == null) return; // Không tìm thấy

            // Chỉ chủ tin nhắn (hoặc Admin - logic này chưa thêm) mới được xóa
            if (message.ApplicationUserId == userId)
            {
                _context.ChatMessages.Remove(message);
                await _context.SaveChangesAsync();

                // Báo cho tất cả client xóa tin nhắn này
                await Clients.All.SendAsync("MessageDeleted", messageId);
            }
        }
    }
}