using LibraryManager.Data;
using LibraryManager.Models;
using LibraryManager.Security;
using Microsoft.AspNetCore.Authorization;
using LibraryManager.Hubs; 
using System.Text.Json.Serialization;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;

var builder = WebApplication.CreateBuilder(args);

// 1. Lấy chuỗi kết nối
var connectionString = builder.Configuration.GetConnectionString("DefaultConnection") ?? throw new InvalidOperationException("Connection string 'DefaultConnection' not found.");

builder.Services.AddDbContext<LibraryDbContext>(options =>
    options.UseMySql(connectionString, ServerVersion.AutoDetect(connectionString)));

builder.Services.AddDefaultIdentity<ApplicationUser>(options => options.SignIn.RequireConfirmedAccount = false)
    // KHÔNG .AddRoles()
    .AddEntityFrameworkStores<LibraryDbContext>();

// 3a. Đăng ký Handler (Trình xử lý)
builder.Services.AddScoped<IAuthorizationHandler, AdminHandler>();

// 3b. Đăng ký Policy (Chính sách)
builder.Services.AddAuthorization(options =>
{
    options.AddPolicy("AdminOnly", policy =>
        policy.Requirements.Add(new AdminRequirement()));
});

builder.Services.AddSingleton<LibraryManager.Services.IUserCascadeDeletionService, LibraryManager.Services.UserCascadeDeletionService>();

// 4. Các dịch vụ khác
builder.Services.AddSignalR();
builder.Services.AddControllersWithViews();
builder.Services.AddRazorPages();

builder.Services.AddControllersWithViews()
    .AddJsonOptions(options =>
    {
        options.JsonSerializerOptions.ReferenceHandler = ReferenceHandler.IgnoreCycles;
    });

builder.Services.AddHttpClient(); // 🔹 Để dùng IHttpClientFactory trong HomeController

var app = builder.Build();

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
    app.UseHsts();
}

app.UseHttpsRedirection();
app.UseStaticFiles();

app.UseRouting();

// Bật Authentication và Authorization
app.UseAuthentication();
app.UseAuthorization();

app.MapHub<ChatHub>("/chatHub");

app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}");

app.MapControllerRoute(
    name: "AdminDashboard",
    pattern: "AdminDashboard", 
    defaults: new { controller = "Admin", action = "Index" });

app.MapRazorPages(); // Map các trang Identity (Login, Register...)

app.Run();

