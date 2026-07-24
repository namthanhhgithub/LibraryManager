using LibraryManager.Data;
using LibraryManager.Models;
using LibraryManager.Security;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace LibraryManager.Controllers
{
    [Authorize(Policy = "AdminOnly")]
    public class CategorySmallsController : Controller
    {
        private readonly LibraryDbContext _context;

        public CategorySmallsController(LibraryDbContext context)
        {
            _context = context;
        }

        // --- API CHO MỤC NHỎ (CATEGORY SMALL) ---

        // GET: /CategorySmalls/GetCategorySmall/5 (Lấy dữ liệu cho modal)
        [HttpGet]
        public async Task<IActionResult> GetCategorySmall(int id)
        {
            var categorySmall = await _context.CategorySmalls.FindAsync(id);
            if (categorySmall == null) return NotFound();
            return Json(categorySmall);
        }

        // DTO (Data Transfer Object) để nhận dữ liệu từ Modal
        public class CategorySmallInputModel
        {
            public int Id { get; set; }
            public string Name { get; set; }
            public int CategoryId { get; set; } // ID của Mục Lớn (Cha)
        }

        // POST: /CategorySmalls/CreateCategorySmall (Lưu từ modal)
        [HttpPost]
        public async Task<IActionResult> CreateCategorySmall([FromBody] CategorySmallInputModel model)
        {
            if (ModelState.IsValid && !string.IsNullOrWhiteSpace(model.Name) && model.CategoryId > 0)
            {
                var categorySmall = new CategorySmall
                {
                    Name = model.Name,
                    CategoryId = model.CategoryId
                };
                _context.Add(categorySmall);
                await _context.SaveChangesAsync();
                return Json(new { success = true });
            }
            return Json(new { success = false, message = "Dữ liệu không hợp lệ." });
        }

        // POST: /CategorySmalls/EditCategorySmall (Lưu từ modal)
        [HttpPost]
        public async Task<IActionResult> EditCategorySmall([FromBody] CategorySmallInputModel model)
        {
            if (ModelState.IsValid && !string.IsNullOrWhiteSpace(model.Name) && model.CategoryId > 0)
            {
                var categorySmall = await _context.CategorySmalls.FindAsync(model.Id);
                if (categorySmall == null) return NotFound();

                categorySmall.Name = model.Name;
                categorySmall.CategoryId = model.CategoryId; // (Cho phép đổi Cha)
                _context.Update(categorySmall);
                await _context.SaveChangesAsync();
                return Json(new { success = true });
            }
            return Json(new { success = false, message = "Dữ liệu không hợp lệ." });
        }

        public class DeleteRequest { public int Id { get; set; } }

        // POST: /CategorySmalls/DeleteCategorySmall (Xóa từ modal)
        [HttpPost]
        public async Task<IActionResult> DeleteCategorySmall([FromBody] DeleteRequest request)
        {
            var categorySmall = await _context.CategorySmalls
                .Include(cs => cs.Books)
                .FirstOrDefaultAsync(cs => cs.Id == request.Id);

            if (categorySmall == null) return NotFound();

            // Không cho xóa nếu còn Sách
            if (categorySmall.Books.Any())
            {
                return Json(new { success = false, message = "Không thể xóa! Mục nhỏ này vẫn còn chứa sách. Vui lòng chuyển sách sang mục khác trước." });
            }

            _context.CategorySmalls.Remove(categorySmall);
            await _context.SaveChangesAsync();
            return Json(new { success = true });
        }
    }
}