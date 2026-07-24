using LibraryManager.Data;
using LibraryManager.Models;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;

namespace LibraryManager.Services
{
    public interface IUserCascadeDeletionService
    {
        Task ScheduleCascadeDeleteAsync(string userId, TimeSpan delay);
    }

    public class UserCascadeDeletionService : IUserCascadeDeletionService
    {
        private readonly IServiceScopeFactory _scopeFactory;
        private readonly ILogger<UserCascadeDeletionService> _logger;

        public UserCascadeDeletionService(IServiceScopeFactory scopeFactory, ILogger<UserCascadeDeletionService> logger)
        {
            _scopeFactory = scopeFactory;
            _logger = logger;
        }

        public Task ScheduleCascadeDeleteAsync(string userId, TimeSpan delay)
        {
            _ = Task.Run(async () =>
            {
                try
                {
                    _logger.LogInformation("Scheduling cascade delete for user {UserId} after {Delay}s", userId, delay.TotalSeconds);
                    await Task.Delay(delay);

                    using var scope = _scopeFactory.CreateScope();
                    var db = scope.ServiceProvider.GetRequiredService<LibraryDbContext>();
                    var userManager = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();

                    var user = await userManager.FindByIdAsync(userId);
                    if (user == null)
                    {
                        _logger.LogWarning("User {UserId} no longer exists.", userId);
                        return;
                    }

                    await using var tx = await db.Database.BeginTransactionAsync();

                    // Collect user message ids first
                    var userMessageIds = await db.ChatMessages
                        .Where(m => m.ApplicationUserId == userId)
                        .Select(m => m.Id)
                        .ToListAsync();

                    // Null replies to those messages (if self-FK is Restrict)
                    if (userMessageIds.Count > 0)
                    {
                        await db.ChatMessages
                            .Where(m => m.ReplyToMessageId.HasValue && userMessageIds.Contains(m.ReplyToMessageId.Value))
                            .ExecuteUpdateAsync(u => u.SetProperty(m => m.ReplyToMessageId, (int?)null));
                    }

                    // Delete content by user
                    await db.ChatMessages.Where(m => m.ApplicationUserId == userId).ExecuteDeleteAsync();
                    await db.Comments.Where(c => c.ApplicationUserId == userId).ExecuteDeleteAsync();
                    await db.BookLikes.Where(l => l.ApplicationUserId == userId).ExecuteDeleteAsync();

                    // Delete the user (Identity handles claims/logins/tokens)
                    var result = await userManager.DeleteAsync(user);
                    if (!result.Succeeded)
                    {
                        await tx.RollbackAsync();
                        _logger.LogWarning("Delete user failed {UserId}: {Errors}", userId, string.Join(", ", result.Errors.Select(e => e.Description)));
                        return;
                    }

                    await tx.CommitAsync();
                    _logger.LogInformation("Cascade deleted user {UserId} and related data.", userId);
                }
                catch (Exception ex)
                {
                    _logger.LogError(ex, "Error while cascade deleting user {UserId}", userId);
                }
            });

            return Task.CompletedTask;
        }
    }
}
