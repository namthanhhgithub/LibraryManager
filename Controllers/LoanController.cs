using LibraryManager.Data;
using LibraryManager.Models;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System;
using System.Linq;
using System.Security.Claims;
using System.Threading.Tasks;
using Microsoft.Extensions.Logging;

namespace LibraryManager.Controllers
{
    [Authorize]
    public class LoanController : Controller
    {
        private readonly LibraryDbContext _context;
        private readonly UserManager<ApplicationUser> _userManager;
        private const int LoanDurationDays = 14;
        private const int RenewDurationDays = 7;
        private readonly ILogger<LoanController> _logger;

        public LoanController(LibraryDbContext context, UserManager<ApplicationUser> userManager, ILogger<LoanController> logger)
        {
            _context = context;
            _userManager = userManager;
            _logger = logger;
        }

        // GET: /Loan/MyLoans (Giữ nguyên)
        public async Task<IActionResult> MyLoans()
        {
            var userId = User.FindFirstValue(ClaimTypes.NameIdentifier);
            var loans = await _context.Loans
                .Include(l => l.Book)
                    .ThenInclude(b => b.Authors)
                .Where(l => l.ApplicationUserId == userId)
                .OrderByDescending(l => l.LoanDate)
                .ToListAsync();

            bool needsSave = false;
            foreach (var loan in loans.Where(l => l.Status == LoanStatus.Borrowed && l.DueDate.Date < DateTime.Now.Date))
            {
                loan.Status = LoanStatus.Overdue;
                needsSave = true;
            }
            if (needsSave) await _context.SaveChangesAsync();

            return View(loans);
        }

        // GET: /Loan/Index (Trang quản lý của Admin)
        [Authorize(Policy = "AdminOnly")]
        public async Task<IActionResult> Index()
        {
            var allLoans = await _context.Loans
                .Include(l => l.Book)
                .Include(l => l.ApplicationUser)
                .OrderByDescending(l => l.LoanDate)
                .ToListAsync();

            bool needsSave = false;
            foreach (var loan in allLoans.Where(l => l.Status == LoanStatus.Borrowed && l.DueDate.Date < DateTime.Now.Date))
            {
                loan.Status = LoanStatus.Overdue;
                needsSave = true;
            }
            if (needsSave) await _context.SaveChangesAsync();

            return View("Index_Admin", allLoans);
        }

        // chuc nang tao phieu muon sach moi (REQUEST 1)
        [HttpPost]
        [ValidateAntiForgeryToken]
        [Authorize(Policy = "AdminOnly")]
        public async Task<IActionResult> Create([FromForm] int bookId, [FromForm] string userId, [FromForm] DateTime dueDate, [FromForm] decimal loanFee)
        {
            var book = await _context.Books.FindAsync(bookId);
            var user = await _userManager.FindByIdAsync(userId);

            if (book == null || user == null)
            {
                return BadRequest(new { success = false, message = "Không tìm thấy Sách hoặc Người dùng." });
            }

            if (book.StockQuantity <= 0)
            {
                return BadRequest(new { success = false, message = "Sách này đã hết hàng, không thể cho mượn." });
            }

            book.StockQuantity--;

            var loan = new Loan
            {
                BookId = bookId,
                ApplicationUserId = userId,
                LoanDate = DateTime.Now,
                DueDate = dueDate,
                Status = LoanStatus.Borrowed,
                LoanFee = loanFee
            };

            _context.Loans.Add(loan);
            await _context.SaveChangesAsync();

            return Ok(new { success = true, message = "Tạo phiếu mượn thành công!" });
        }

        // yeu cau tra sach (REQUEST 2)
        public class ReturnBookRequest
        {
            public int LoanId { get; set; }
            public string Reason { get; set; } // Lý do
            public decimal FineAmount { get; set; } // Số tiền phạt (do Admin quyết định)
            public bool ApplyFine { get; set; } // Admin có bấm "Có phạt" không
            public bool IsLost { get; set; } // Mất sách?
        }

        // tra lai sach (REQUEST 2)
        [HttpPost]
        [ValidateAntiForgeryToken]
        [Authorize(Policy = "AdminOnly")]
        public async Task<IActionResult> ReturnBook([FromForm] ReturnBookRequest request)
        {
            var loan = await _context.Loans
                .Include(l => l.Book)
                .Include(l => l.ApplicationUser)
                .FirstOrDefaultAsync(l => l.Id == request.LoanId);

            if (loan == null)
            {
                return NotFound(new { success = false, message = "Không tìm thấy phiếu mượn." });
            }

            if (loan.Status == LoanStatus.Returned)
            {
                return BadRequest(new { success = false, message = "Sách này đã được trả rồi." });
            }

            // Cập nhật phiếu mượn
            loan.ReturnDate = DateTime.Now;
            loan.Status = LoanStatus.Returned;

            // Xác định có phải mất sách không
            bool isLost = request.IsLost;
            if (!isLost && !string.IsNullOrWhiteSpace(request.Reason))
            {
                var r = request.Reason.Trim().ToLowerInvariant();
                if (r.Contains("mất sách") || r.Contains("làm mất")) isLost = true;
            }

            // Chỉ cộng lại số lượng khi KHÔNG mất sách
            if (!isLost)
            {
                loan.Book.StockQuantity++;
            }

            if (request.ApplyFine)
            {
                if (string.IsNullOrWhiteSpace(request.Reason))
                {
                    return BadRequest(new { success = false, message = "Vui lòng nhập lý do phạt." });
                }

                loan.FineAmount = request.FineAmount;
                loan.ApplicationUser.Balance -= loan.FineAmount;
                loan.Reason = request.Reason;

                TempData["Warning"] = $"Đã ghi nhận trả sách. Áp dụng phạt: {loan.FineAmount:N0} VNĐ. Lý do: {loan.Reason}";
            }
            else
            {
                loan.FineAmount = 0;
                loan.Reason = "Đúng hạn";
                TempData["Success"] = "Đã ghi nhận trả sách (không phạt).";
            }

            await _context.SaveChangesAsync();

            return Ok(new { success = true, message = "Trả sách thành công!" });
        }

        // POST: /Loan/Renew
        [HttpPost]
        [ValidateAntiForgeryToken]
        [Authorize(Policy = "AdminOnly")]
        public async Task<IActionResult> Renew([FromForm] int loanId, [FromForm] DateTime? newDueDate)
        {
            var loan = await _context.Loans.FirstOrDefaultAsync(l => l.Id == loanId);
            var isAjax = string.Equals(Request.Headers["X-Requested-With"], "XMLHttpRequest", StringComparison.OrdinalIgnoreCase);

            if (loan == null)
            {
                if (isAjax) return NotFound(new { success = false, message = "Không tìm thấy phiếu mượn." });
                return NotFound();
            }

            if (loan.IsRenewed)
            {
                var msg = "Phiếu này đã gia hạn 1 lần rồi.";
                if (isAjax) return BadRequest(new { success = false, message = msg });
                TempData["Error"] = msg;
                return RedirectToAction("Index");
            }

            if (loan.Status == LoanStatus.Overdue || loan.DueDate.Date < DateTime.Now.Date)
            {
                var msg = "Sách đã quá hạn, không thể gia hạn.";
                if (isAjax) return BadRequest(new { success = false, message = msg });
                TempData["Error"] = msg;
                return RedirectToAction("Index");
            }

            if (newDueDate.HasValue)
            {
                var proposed = newDueDate.Value.Date;
                if (proposed < loan.DueDate.Date)
                {
                    var msg = "Hạn trả mới phải lớn hơn hoặc bằng hạn trả hiện tại.";
                    if (isAjax) return BadRequest(new { success = false, message = msg });
                    TempData["Error"] = msg;
                    return RedirectToAction("Index");
                }
                loan.DueDate = proposed;
            }
            else
            {
                // Giữ hành vi cũ nếu không truyền ngày mới
                loan.DueDate = loan.DueDate.AddDays(RenewDurationDays);
            }

            loan.IsRenewed = true;
            await _context.SaveChangesAsync();

            var okMsg = $"Gia hạn thành công. Hạn trả mới: {loan.DueDate:dd/MM/yyyy}";
            if (isAjax) return Ok(new { success = true, message = okMsg });

            TempData["Success"] = okMsg;
            return RedirectToAction("Index");
        }

        // ==========================================================
        // ===== API CHO SELECT2 (Giữ nguyên) =====
        // ==========================================================

        [HttpGet]
        [Authorize(Policy = "AdminOnly")]
        public async Task<IActionResult> SearchUsers(string term)
        {
            var users = await _userManager.Users
                .Where(u => string.IsNullOrEmpty(term) || u.UserName.Contains(term) || u.Email.Contains(term))
                .Select(u => new { id = u.Id, text = $"{u.UserName} ({u.Email})" })
                .Take(20)
                .ToListAsync();
            return Ok(users);
        }

        [HttpGet]
        [Authorize(Policy = "AdminOnly")]
        public async Task<IActionResult> SearchBooks(string term)
        {
            var books = await _context.Books
                .Where(b => (string.IsNullOrEmpty(term) || b.Title.Contains(term)) && b.StockQuantity > 0)
                .Select(b => new { id = b.Id, text = $"{b.Title} (Còn: {b.StockQuantity})" })
                .Take(20)
                .ToListAsync();
            return Ok(books);
        }

        // Xóa phiếu mượn sai: +1 sách về kho, chỉ cho phép khi phiếu chưa hoàn tất
        [HttpPost("/Loan/DeleteLoan")]
        [ValidateAntiForgeryToken]
        [Authorize(Policy = "AdminOnly")]
        public async Task<IActionResult> DeleteLoan([FromForm] int loanId)
        {
            var loan = await _context.Loans
                .Include(l => l.Book)
                .FirstOrDefaultAsync(l => l.Id == loanId);

            if (loan == null)
                return NotFound(new { success = false, message = "Không tìm thấy phiếu mượn." });

            if (loan.Status == LoanStatus.Returned)
                return BadRequest(new { success = false, message = "Phiếu đã hoàn tất, không thể xóa." });

            if (loan.Book != null)
            {
                loan.Book.StockQuantity += 1;
            }

            _context.Loans.Remove(loan);
            await _context.SaveChangesAsync();

            return Ok(new { success = true, message = "Đã xóa phiếu và hoàn trả 1 sách vào kho." });
        }
    }
}