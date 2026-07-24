using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using LibraryManager.Data;
using LibraryManager.Models;
using Microsoft.AspNetCore.Authorization;

namespace LibraryManager.Controllers
{
    [Authorize(Policy = "AdminOnly")] // Bảo vệ toàn bộ Controller
    public class BooksController : Controller
    {
        private readonly LibraryDbContext _context;

        public BooksController(LibraryDbContext context)
        {
            _context = context;
        }

        // 1. thanh categorysmallid o viewdata di
        public async Task<IActionResult> Index(string searchString)
        {
            ViewData["CurrentFilter"] = searchString;

            var booksQuery = _context.Books
                .Include(b => b.CategorySmall)
                .Include(b => b.Authors)
                .AsQueryable();

            if (!string.IsNullOrEmpty(searchString))
            {
                string collation = "utf8mb4_unicode_ci";
                booksQuery = booksQuery.Where(b =>
                    EF.Functions.Collate(b.Title, collation).Contains(searchString) ||
                    EF.Functions.Collate(b.Isbn, collation).Contains(searchString) ||
                    b.Authors.Any(a => EF.Functions.Collate(a.Name, collation).Contains(searchString))
                );
            }
            var model = await booksQuery.OrderByDescending(b => b.Id).ToListAsync();
            return View(model);
        }

        // 2. endpoint cho cac modal
        // GET: /api/Authors
        [HttpGet("/api/Authors")]
        public async Task<IActionResult> GetAuthors([FromQuery] string? term)
        {
            IQueryable<Author> q = _context.Authors;

            if (!string.IsNullOrWhiteSpace(term))
            {
                term = term.Trim();
                q = q.Where(a => a.Name.Contains(term));
            }

            var authors = await q
                .OrderBy(a => a.Name)
                .Take(30)
                .Select(a => new { a.Id, a.Name })
                .ToListAsync();

            return Ok(authors);
        }

        // GET: /api/CategorySmalls
        [HttpGet("/api/CategorySmalls")]
        public async Task<IActionResult> GetCategorySmalls()
        {
            var categories = await _context.CategorySmalls
                                    .Include(cs => cs.Category) // Lấy cả category cha
                                    .OrderBy(cs => cs.Category.Name).ThenBy(cs => cs.Name)
                                    .Select(cs => new {
                                        cs.Id,
                                        cs.Name,
                                        CategoryName = cs.Category.Name // Trả về tên cha để JS hiển thị
                                    })
                                    .ToListAsync();
            return Ok(categories);
        }

        // GET: api/Books/5 (Dùng cho modal Edit)
        [HttpGet("/api/Books/{id}")]
        public async Task<IActionResult> GetBook(int id)
        {
            var book = await _context.Books
                .Include(b => b.Authors)
                .AsNoTracking()
                .FirstOrDefaultAsync(b => b.Id == id);

            if (book == null) return NotFound();

            var bookData = new
            {
                book.Id,
                book.Title,
                book.Isbn,
                book.Publisher,
                book.Summary,
                book.ImagePath,
                book.Location,
                book.Price,
                book.StockQuantity,
                book.CategorySmallId,
                Authors = book.Authors.Select(a => new { a.Id, a.Name }).ToList()
            };

            return Ok(bookData);
        }

        // 3. ham create da sua (xu ly tac gia)
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create(
            [Bind("Id,Title,Isbn,Publisher,Summary,ImagePath,Location,Price,CategorySmallId,StockQuantity")] Book book,
            List<int> SelectedAuthorIds,
            List<string> NewAuthorNames)
        {
            if (!ModelState.IsValid)
            {
                var errors = ModelState.Values.SelectMany(v => v.Errors).Select(e => e.ErrorMessage).ToList();
                return BadRequest(new { success = false, errors });
            }

            if (SelectedAuthorIds != null)
            {
                book.Authors = new List<Author>();
                foreach (var authorId in SelectedAuthorIds)
                {
                    var author = await _context.Authors.FindAsync(authorId);
                    if (author != null) book.Authors.Add(author);
                }
            }

            _context.Add(book);
            await _context.SaveChangesAsync();
            return Ok(new { success = true, id = book.Id });
        }

        // 4. ham edit da sua (xu ly tac gia)
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(int id,
            [Bind("Id,Title,Isbn,Publisher,Summary,ImagePath,Location,Price,CategorySmallId,StockQuantity")] Book book,
            List<int> SelectedAuthorIds,
            List<string> NewAuthorNames)
        {
            if (id != book.Id)
                return BadRequest(new { success = false, message = "ID không khớp." });

            var bookToUpdate = await _context.Books
                .Include(b => b.Authors)
                .FirstOrDefaultAsync(b => b.Id == id);

            if (bookToUpdate == null)
                return NotFound(new { success = false, message = "Không tìm thấy sách." });

            if (!ModelState.IsValid)
            {
                var errors = ModelState.Values.SelectMany(v => v.Errors).Select(e => e.ErrorMessage).ToList();
                return BadRequest(new { success = false, errors });
            }

            bookToUpdate.Title = book.Title;
            bookToUpdate.Isbn = book.Isbn;
            bookToUpdate.Publisher = book.Publisher;
            bookToUpdate.Summary = book.Summary;
            bookToUpdate.ImagePath = book.ImagePath;
            bookToUpdate.Location = book.Location;
            bookToUpdate.Price = book.Price;
            bookToUpdate.StockQuantity = book.StockQuantity;
            bookToUpdate.CategorySmallId = book.CategorySmallId;

            bookToUpdate.Authors.Clear();
            if (SelectedAuthorIds != null)
            {
                foreach (var authorId in SelectedAuthorIds)
                {
                    var author = await _context.Authors.FindAsync(authorId);
                    if (author != null) bookToUpdate.Authors.Add(author);
                }
            }

            await _context.SaveChangesAsync();
            return Ok(new { success = true });
        }

        // 5. ham delete da sua
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            var book = await _context.Books.FindAsync(id);
            if (book != null)
            {
                _context.Books.Remove(book);
                await _context.SaveChangesAsync();
                return Json(new { success = true });
            }
            return Json(new { success = false, message = "Không tìm thấy sách." });
        }

        // 6. them tac gia moi (neu chua co)
        [HttpPost("/api/Authors")]
        public async Task<IActionResult> CreateAuthor([FromBody] AuthorCreateDto dto)
        {
            if (dto == null || string.IsNullOrWhiteSpace(dto.Name))
                return BadRequest(new { success = false, message = "Tên tác giả không hợp lệ." });

            var name = dto.Name.Trim();
            var existing = await _context.Authors.FirstOrDefaultAsync(a => a.Name == name);
            if (existing != null)
                return Ok(new { success = true, id = existing.Id, name = existing.Name, existed = true });

            var author = new Author { Name = name };
            _context.Authors.Add(author);
            await _context.SaveChangesAsync();
            return Ok(new { success = true, id = author.Id, name = author.Name, existed = false });
        }

        public class AuthorCreateDto
        {
            public string Name { get; set; }
        }

        private bool BookExists(int id)
        {
            return _context.Books.Any(e => e.Id == id);
        }
    }
}