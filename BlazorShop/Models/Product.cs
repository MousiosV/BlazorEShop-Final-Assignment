using System.ComponentModel.DataAnnotations.Schema;

namespace BlazorShop.Models
{
    public class Product
    {
        public int Id { get; set; }
        public string Name { get; set; } = string.Empty;
        public string? Description { get; set; }
        public decimal Price { get; set; }
        public string? Category { get; set; }
        public string? ImageUrl { get; set; }
        [Column("stock")]
        public int Stock { get; set; } = 10;
    }
}

