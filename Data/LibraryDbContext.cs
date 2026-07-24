using LibraryManager.Models;
using Microsoft.EntityFrameworkCore;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Identity.EntityFrameworkCore;
using System;

namespace LibraryManager.Data
{
    public class LibraryDbContext : IdentityDbContext<ApplicationUser>
    {
        public LibraryDbContext(DbContextOptions<LibraryDbContext> options) : base(options) { }

        public DbSet<Book> Books { get; set; }
        public DbSet<Author> Authors { get; set; }
        public DbSet<Category> Categories { get; set; }
        public DbSet<CategorySmall> CategorySmalls { get; set; }
        public DbSet<Comment> Comments { get; set; }
        public DbSet<BookLike> BookLikes { get; set; }
        public DbSet<ChatMessage> ChatMessages { get; set; }
        public DbSet<Loan> Loans { get; set; }
        protected override void OnModelCreating(ModelBuilder builder)
        {
            base.OnModelCreating(builder);

            builder.Entity<Book>().HasIndex(b => b.DateAdded);

            // Cascade from ApplicationUser to dependents
            builder.Entity<Comment>()
                .HasOne(c => c.ApplicationUser)
                .WithMany()
                .HasForeignKey(c => c.ApplicationUserId)
                .OnDelete(DeleteBehavior.Cascade);

            builder.Entity<BookLike>()
                .HasOne<ApplicationUser>()
                .WithMany()
                .HasForeignKey(l => l.ApplicationUserId)
                .OnDelete(DeleteBehavior.Cascade);

            builder.Entity<ChatMessage>()
                .HasOne(m => m.ApplicationUser)
                .WithMany()
                .HasForeignKey(m => m.ApplicationUserId)
                .OnDelete(DeleteBehavior.Cascade);

            // Self reference: when a replied message is deleted, null the reference
            builder.Entity<ChatMessage>()
                .HasOne(m => m.ReplyToMessage)
                .WithMany()
                .HasForeignKey(m => m.ReplyToMessageId)
                .OnDelete(DeleteBehavior.SetNull);

            builder.Entity<Loan>(e =>
            {
                e.HasOne(l => l.ApplicationUser)
                 .WithMany()
                 .HasForeignKey(l => l.ApplicationUserId)
                 .OnDelete(DeleteBehavior.Restrict);

                e.HasOne(l => l.Book)
                 .WithMany()
                 .HasForeignKey(l => l.BookId)
                 .OnDelete(DeleteBehavior.Restrict);

                // === THÊM DÒNG NÀY ===
                e.Property(l => l.LoanFee).HasColumnType("decimal(18,2)");
                e.Property(l => l.LoanFee).HasColumnType("decimal(18,2)");
                e.Property(l => l.Reason).HasMaxLength(500); // <-- Thêm dòng này
            });
        }

        public override int SaveChanges() { StampDateAdded(); return base.SaveChanges(); }
        public override Task<int> SaveChangesAsync(CancellationToken cancellationToken = default)
        { StampDateAdded(); return base.SaveChangesAsync(cancellationToken); }

        private void StampDateAdded()
        {
            var nowLocal = DateTime.Now;
            foreach (var entry in ChangeTracker.Entries<Book>())
            {
                if (entry.State == EntityState.Added && entry.Entity.DateAdded == default)
                    entry.Entity.DateAdded = nowLocal;

                if (entry.State == EntityState.Modified)
                    entry.Property(nameof(Book.DateAdded)).IsModified = false;
            }
        }
    }
}