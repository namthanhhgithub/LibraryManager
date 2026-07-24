using LibraryManager.Data;
using LibraryManager.Models;
using LibraryManager.Security;
using LibraryManager.ViewModels;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace LibraryManager.Controllers
{
    [Authorize(Policy = "AdminOnly")]
    public class CategoriesController : Controller
    {
        private readonly LibraryDbContext _context;

        public CategoriesController(LibraryDbContext context)
        {
            _context = context;
        }

        // GET: /Categories/Index/5 
        public async Task<IActionResult> Index(int? id)
        {
            var viewModel = new CategoryManagementViewModel();
            viewModel.AllCategories = await _context.Categories
                .Include(c => c.CategorySmalls)
                .AsNoTracking()
                .ToListAsync();

            if (id != null)
            {
                viewModel.ChildCategories = await _context.CategorySmalls
                    .Where(cs => cs.CategoryId == id)
                    .AsNoTracking()
                    .ToListAsync();

                var activeCategory = viewModel.AllCategories.FirstOrDefault(c => c.Id == id);
                if (activeCategory != null)
                {
                    viewModel.ActiveCategoryId = id;
                    viewModel.ActiveCategoryName = activeCategory.Name;
                }
            }
            return View(viewModel);
        }

        // --- API CHO MỤC LỚN (CATEGORY) ---

        // GET: /Categories/GetCategory/5 (Lấy dữ liệu cho modal)
        [HttpGet]
        public async Task<IActionResult> GetCategory(int id)
        {
            var category = await _context.Categories.FindAsync(id);
            if (category == null) return NotFound();
            return Json(category); // Trả về JSON
        }

        // DTO (Data Transfer Object) để nhận dữ liệu từ Modal
        public class CategoryInputModel
        {
            public int Id { get; set; }
            public string Name { get; set; }
        }

        // POST: /Categories/CreateCategory (Lưu từ modal)
        [HttpPost]
        public async Task<IActionResult> CreateCategory([FromBody] CategoryInputModel model)
        {
            if (ModelState.IsValid && !string.IsNullOrWhiteSpace(model.Name))
            {
                var category = new Category { Name = model.Name };
                _context.Add(category);
                await _context.SaveChangesAsync();
                return Json(new { success = true, newId = category.Id });
            }
            return Json(new { success = false, message = "Tên không hợp lệ." });
        }

        // POST: /Categories/EditCategory (Lưu từ modal)
        [HttpPost]
        public async Task<IActionResult> EditCategory([FromBody] CategoryInputModel model)
        {
            if (ModelState.IsValid && !string.IsNullOrWhiteSpace(model.Name))
            {
                var category = await _context.Categories.FindAsync(model.Id);
                if (category == null) return NotFound();

                category.Name = model.Name;
                _context.Update(category);
                await _context.SaveChangesAsync();
                return Json(new { success = true });
            }
            return Json(new { success = false, message = "Tên không hợp lệ." });
        }

        // DTO cho request Xóa
        public class DeleteRequest { public int Id { get; set; } }

        // POST: /Categories/DeleteCategory (Xóa từ modal)
        [HttpPost]
        public async Task<IActionResult> DeleteCategory([FromBody] DeleteRequest request)
        {
            var category = await _context.Categories
                .Include(c => c.CategorySmalls)
                .FirstOrDefaultAsync(c => c.Id == request.Id);

            if (category == null) return NotFound();

            // Không cho xóa nếu còn Mục con
            if (category.CategorySmalls.Any())
            {
                return Json(new { success = false, message = "Không thể xóa! Mục lớn này vẫn còn chứa mục con. Vui lòng xóa các mục con trước." });
            }

            _context.Categories.Remove(category);
            await _context.SaveChangesAsync();
            return Json(new { success = true });
        }
    }
}