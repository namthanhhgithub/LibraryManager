using System.Collections.Generic;

namespace LibraryManager.Models
{
    public class CategorySmall
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public int CategoryId { get; set; } // Khóa ngoại
        public Category? Category { get; set; } // Navigation
        public ICollection<Book> Books { get; set; } = new List<Book>();
    }
}