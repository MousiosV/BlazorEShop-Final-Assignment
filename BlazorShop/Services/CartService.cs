using BlazorShop.Models;

namespace BlazorShop.Services
{
    public class CartService
    {
        public List<Product> CartItems { get; private set; } = new List<Product>();

        public void AddToCart(Product product)
        {
            CartItems.Add(product);
        }

        public void RemoveFromCart(Product product)
        {
            CartItems.Remove(product);
        }

        public decimal GetTotal()
        {
            return CartItems.Sum(p => p.Price);
        }

        public void ClearCart()
        {
            CartItems.Clear();
        }
    }
}
