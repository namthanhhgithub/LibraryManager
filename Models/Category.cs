namespace LibraryManager.Models
{
    public class Category
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public ICollection<CategorySmall> CategorySmalls { get; set; } = new List<CategorySmall>();
    }
}