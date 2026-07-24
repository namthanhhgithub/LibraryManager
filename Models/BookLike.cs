namespace LibraryManager.Models
{
    public class BookLike
    {
        public int Id { get; set; }
        public string ApplicationUserId { get; set; }
        public int BookId { get; set; }
    }
}