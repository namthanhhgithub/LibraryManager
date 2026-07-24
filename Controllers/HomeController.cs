using LibraryManager.Data;
using LibraryManager.Models;
using LibraryManager.ViewModels;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Diagnostics;
using System.Net.Http.Headers;
using System.Security.Claims;
using System.Text;
using System.Text.Json;
using System.Threading.Tasks;

namespace LibraryManager.Controllers
{
    public class HomeController : Controller
    {
        private readonly ILogger<HomeController> _logger;
        private readonly LibraryDbContext _context;
        private readonly IConfiguration _configuration;
        private readonly HttpClient _httpClient;

        public HomeController(ILogger<HomeController> logger, LibraryDbContext context, IConfiguration configuration)
        {
            _logger = logger;
            _context = context;
            _configuration = configuration;
            _httpClient = new HttpClient();
        }

        public async Task<IActionResult> Index(int? categoryId, int? categorySmallId, string? searchString)
        {
            var viewModel = new HomeViewModel();
            ViewData["CurrentSearch"] = searchString;
            viewModel.HasSearch = !string.IsNullOrEmpty(searchString);

            viewModel.Categories = await _context.Categories
                .Include(c => c.CategorySmalls)
                    .ThenInclude(cs => cs.Books)
                .AsNoTracking()
                .ToListAsync();

            var booksQuery = _context.Books
                .Include(b => b.Authors)
                .AsNoTracking();

            if (viewModel.HasSearch)
            {
                string collation = "utf8mb4_unicode_ci";
                booksQuery = booksQuery.Where(b =>
                    EF.Functions.Collate(b.Title, collation).Contains(searchString) ||
                    b.Authors.Any(a => EF.Functions.Collate(a.Name, collation).Contains(searchString))
                );
            }

            List<int> categorySmallIdsToFilter = new List<int>();
            bool categoryFilterWasApplied = false;

            if (categorySmallId.HasValue)
            {
                categoryFilterWasApplied = true;
                categorySmallIdsToFilter.Add(categorySmallId.Value);
                viewModel.CurrentCategorySmallId = categorySmallId.Value;

                var catSmall = await _context.CategorySmalls
                                            .Include(cs => cs.Category)
                                            .AsNoTracking()
                                            .FirstOrDefaultAsync(cs => cs.Id == categorySmallId.Value);
                if (catSmall != null)
                {
                    viewModel.ActiveCategorySmallName = catSmall.Name;
                    viewModel.ActiveCategoryParentName = catSmall.Category?.Name;
                }
            }
            else if (categoryId.HasValue)
            {
                categoryFilterWasApplied = true;
                var childIds = await _context.CategorySmalls
                    .Where(cs => cs.CategoryId == categoryId.Value)
                    .Select(cs => cs.Id)
                    .ToListAsync();

                if (childIds.Any()) { categorySmallIdsToFilter.AddRange(childIds); }
                viewModel.CurrentCategoryId = categoryId.Value;

                var cat = await _context.Categories
                                      .AsNoTracking()
                                      .FirstOrDefaultAsync(c => c.Id == categoryId.Value);
                if (cat != null)
                {
                    viewModel.ActiveCategoryName = cat.Name;
                }
            }

            if (categoryFilterWasApplied)
            {
                if (categorySmallIdsToFilter.Any())
                {
                    booksQuery = booksQuery.Where(b =>
                        categorySmallIdsToFilter.Contains(b.CategorySmallId)
                    );
                }
                else
                {
                    booksQuery = booksQuery.Where(b => false);
                }
            }

                viewModel.Books = await booksQuery.ToListAsync();

            if (!viewModel.HasSearch)
            {
                var sevenDaysAgo = DateTime.Now.AddDays(-7); // Dùng local time cho phù hợp với DateAdded
                var newBooksQuery = _context.Books
                    .Where(b => b.DateAdded >= sevenDaysAgo)
                    .Include(b => b.Authors)
                    .OrderByDescending(b => b.DateAdded)
                    .ThenByDescending(b => b.Id)
                    .AsNoTracking();

                if (categoryFilterWasApplied)
                {
                    if (categorySmallIdsToFilter.Any())
                    {
                        newBooksQuery = newBooksQuery.Where(b =>
                            categorySmallIdsToFilter.Contains(b.CategorySmallId)
                        );
                    }
                    else
                    {
                        newBooksQuery = newBooksQuery.Where(b => false);
                    }
                }

                viewModel.NewBooks = await newBooksQuery.ToListAsync();
            }
            else
            {
                viewModel.NewBooks = new List<Book>();
            }

            viewModel.RecommendedBooks = await _context.Books
                .OrderByDescending(b => b.ViewCount)
                .Take(5)
                .AsNoTracking()
                .ToListAsync();

            return View(viewModel);
        }

        [Authorize]
        public async Task<IActionResult> Details(int? id)
        {
            if (id == null) return NotFound();

            var book = await _context.Books
                .Include(b => b.CategorySmall).ThenInclude(cs => cs.Category)
                .Include(b => b.Authors)
                .AsNoTracking()
                .FirstOrDefaultAsync(m => m.Id == id);

            if (book == null) return NotFound();

            var userId = User.FindFirstValue(ClaimTypes.NameIdentifier);

            var comments = await _context.Comments
                .Where(c => c.BookId == id)
                .Include(c => c.ApplicationUser)
                .OrderByDescending(c => c.PostedAt)
                .AsNoTracking()
                .ToListAsync();

            var viewModel = new BookDetailViewModel
            {
                Book = book,
                Categories = await _context.Categories
                    .Include(c => c.CategorySmalls)
                        .ThenInclude(cs => cs.Books)
                    .AsNoTracking()
                    .ToListAsync(),
                RecommendedBooks = await _context.Books
                    .OrderByDescending(b => b.ViewCount)
                    .Where(b => b.Id != id)
                    .Take(5)
                    .AsNoTracking()
                    .ToListAsync(),
                Comments = comments,
                UserHasLiked = (userId != null) && await _context.BookLikes
                    .AnyAsync(l => l.BookId == id && l.ApplicationUserId == userId),
                IsAdmin = false
            };

            if (User.Identity.IsAuthenticated)
            {
                var user = await _context.Users.AsNoTracking().FirstOrDefaultAsync(u => u.Id == userId);
                viewModel.IsAdmin = user?.isAdmin ?? false;
            }

            try
            {
                await _context.Books
                    .Where(b => b.Id == id)
                    .ExecuteUpdateAsync(s => s.SetProperty(b => b.ViewCount, b => b.ViewCount + 1));
            }
            catch (DbUpdateException) { }

            return View(viewModel);
        }

        public IActionResult Privacy() => View();

        [ResponseCache(Duration = 0, Location = ResponseCacheLocation.None, NoStore = true)]
        public IActionResult Error() => View(new ErrorViewModel { RequestId = Activity.Current?.Id ?? HttpContext.TraceIdentifier });

        [HttpGet]
        public IActionResult GetBookSuggestions(string query)
        {
            if (string.IsNullOrEmpty(query))
            {
                return Json(new { success = false, message = "Query rỗng." });
            }

            var analysis = AnalyzeQuery(query);
            string searchTerm = analysis.SearchTerm;

            if (string.IsNullOrEmpty(searchTerm))
            {
                return Json(new { success = false, message = $"Vui lòng nhập tên sách, tác giả, hoặc chủ đề cụ thể hơn. (Ví dụ: 'Sách lập trình C#')" });
            }

            var allBooks = _context.Books
                .Include(b => b.Authors)
                .Include(b => b.CategorySmall).ThenInclude(cs => cs.Category)
                .OrderByDescending(b => b.ViewCount)
                .ToList();

            var searchTerms = searchTerm.ToLower().Split(' ', StringSplitOptions.RemoveEmptyEntries);

            var matchingBooks = allBooks
                .Where(b =>
                    searchTerms.Any(term => b.Title.ToLower().Contains(term)) ||
                    b.Authors.Any(a => searchTerms.Any(term => a.Name.ToLower().Contains(term)))
                )
                .Take(5)
                .ToList();

            if (!matchingBooks.Any())
            {
                return Json(new { success = false, message = $"Rất tiếc, tôi không tìm thấy sách nào khớp với <b>'{searchTerm}'</b> trong thư viện." });
            }

            if (analysis.Intent == "LOCATION" || analysis.Intent == "PRICE")
            {
                var book = matchingBooks.First();
                string message;
                if (analysis.Intent == "LOCATION")
                {
                    message = $"Cuốn sách <b>'{book.Title}'</b> (danh mục <b>{book.CategorySmall.Category.Name}</b>) hiện đang nằm ở vị trí: <b>{book.Location ?? "Chưa được phân loại"}</b>.";
                }
                else
                {
                    message = $"Tôi tìm thấy quyển sách <b>'{book.Title}'</b> với giá mượn là: <b>{book.Price:N0} VNĐ</b>.";
                }

                return Json(new
                {
                    success = true,
                    message = message,
                    books = matchingBooks.Select(b => new {
                        b.Id,
                        b.Title,
                        b.ImagePath,
                        Authors = b.Authors.Select(a => a.Name).ToList(),
                        b.Location
                    }).ToList()
                });
            }

            return Json(new
            {
                success = true,
                message = $"Dưới đây là {matchingBooks.Count} sách tôi tìm thấy có liên quan đến <b>'{searchTerm}'</b>:",
                books = matchingBooks.Select(b => new {
                    b.Id,
                    b.Title,
                    b.ImagePath,
                    Authors = b.Authors.Select(a => a.Name).ToList(),
                    b.Location
                }).ToList()
            });
        }

        private (string Intent, string SearchTerm) AnalyzeQuery(string query)
        {
            var lowerQuery = (query ?? string.Empty).ToLower().Trim();
            string intent = "SUGGESTION";
            string searchTerm = lowerQuery;

            if (lowerQuery.Contains("ở đâu") || lowerQuery.Contains("vị trí") || lowerQuery.Contains("kệ"))
            {
                _logger.LogInformation("Intent changed to LOCATION");
                intent = "LOCATION";
                searchTerm = lowerQuery.Replace("ở đâu", "").Replace("vị trí", "").Replace("kệ", "").Trim();
            }
            else if (lowerQuery.Contains("giá") || lowerQuery.Contains("tiền") || lowerQuery.Contains("bao nhiêu"))
            {
                intent = "PRICE";
                searchTerm = lowerQuery.Replace("giá", "").Replace("tiền", "").Replace("bao nhiêu", "").Trim();
            }

            string[] noiseWords = { "tôi muốn", "hỏi về", "về sách", "sách liên quan", "liên quan về", "tìm sách", "muốn tìm" };
            foreach (var word in noiseWords) { searchTerm = searchTerm.Replace(word, " "); }
            searchTerm = new string(searchTerm.Where(c => char.IsLetterOrDigit(c) || char.IsWhiteSpace(c)).ToArray()).Trim();

            return (intent, searchTerm);
        }

        public class AskAIRequest
        {
            public string Question { get; set; }
        }

        [HttpPost]
        public async Task<IActionResult> AskAI([FromBody] AskAIRequest request)
        {
            if (request == null || string.IsNullOrWhiteSpace(request.Question))
            {
                return Json(new { success = false, message = "Vui lòng nhập câu hỏi." });
            }

            try
            {
                var apiKey = _configuration["Gemini:ApiKey"];
                if (string.IsNullOrEmpty(apiKey))
                {
                    return Json(new { success = false, message = "Lỗi cấu hình: Không tìm thấy Gemini API Key." });
                }

                var url = $"https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-pro:generateContent?key={apiKey}";

                var systemPrompt = "Bạn là AI trợ lý của thư viện, luôn trả lời thân thiện, súc tích và hữu ích. Hãy ưu tiên nói về sách, tri thức, học tập hoặc những câu hỏi liên quan đến thư viện.";

                var payload = new
                {
                    systemInstruction = new
                    {
                        parts = new[] { new { text = systemPrompt } }
                    },
                    contents = new[]
                    {
                        new {
                            parts = new[]
                            {
                                new { text = request.Question }
                            }
                        }
                    }
                };

                var response = await _httpClient.PostAsync(
                    url,
                    new StringContent(JsonSerializer.Serialize(payload), Encoding.UTF8, "application/json")
                );

                var responseText = await response.Content.ReadAsStringAsync();

                if (!response.IsSuccessStatusCode)
                {
                    using var errorDoc = JsonDocument.Parse(responseText);
                    var errorMsg = errorDoc.RootElement.GetProperty("error").GetProperty("message").GetString();
                    return Json(new { success = false, message = $"Lỗi từ AI (Gemini): {errorMsg}" });
                }

                using var doc = JsonDocument.Parse(responseText);

                if (!doc.RootElement.TryGetProperty("candidates", out var candidates) || candidates.GetArrayLength() == 0)
                {
                    if (doc.RootElement.TryGetProperty("promptFeedback", out var feedback) && feedback.TryGetProperty("blockReason", out var reason))
                    {
                        return Json(new { success = false, message = $"AI đã chặn câu hỏi này. Lý do: {reason.GetString()}" });
                    }
                    return Json(new { success = false, message = "Phản hồi từ AI không hợp lệ." });
                }

                var content = candidates[0]
                    .GetProperty("content")
                    .GetProperty("parts")[0]
                    .GetProperty("text")
                    .GetString();

                return Json(new
                {
                    success = true,
                    message = content ?? "Xin lỗi, tôi chưa hiểu rõ câu hỏi của bạn 😅"
                });
            }
            catch (Exception ex)
            {
                return Json(new { success = false, message = "Lỗi khi gọi AI: " + ex.Message });
            }
        }

        [HttpGet]
        [Authorize]
        [Route("api/chat/history")]
        public async Task<IActionResult> GetChatHistory()
        {
            var messages = await _context.ChatMessages
                .Include(m => m.ApplicationUser)
                .Include(m => m.ReplyToMessage)
                    .ThenInclude(reply => reply.ApplicationUser)
                .OrderByDescending(m => m.Timestamp)
                .Take(50)
                .OrderBy(m => m.Timestamp)
                .Select(m => new {
                    messageId = m.Id,
                    senderId = m.ApplicationUserId,
                    senderName = m.ApplicationUser.UserName,
                    message = m.Content,
                    timestamp = m.Timestamp.ToString("HH:mm dd/MM/yy"),
                    repliedToUser = m.ReplyToMessageId.HasValue ? m.ReplyToMessage.ApplicationUser.UserName : null,
                    repliedText = m.ReplyToMessageId.HasValue ? m.ReplyToMessage.Content : null
                })
                .ToListAsync();

            return Ok(messages);
        }
    }
}