using Microsoft.EntityFrameworkCore;
using BlazorShop.Data;
using BlazorShop.Models;
using Microsoft.Extensions.DependencyInjection; 

namespace BlazorShop.Services
{
    public class UserService
    {
        private readonly IServiceScopeFactory _scopeFactory;

        public event Action? OnChange;

        public bool IsAdminLoggedIn { get; private set; } = false;

        public UserService(IServiceScopeFactory scopeFactory)
        {
            _scopeFactory = scopeFactory;
        }

        public async Task<bool> LoginAsync(string username, string password)
        {
            using (var scope = _scopeFactory.CreateScope())
            {
                var context = scope.ServiceProvider.GetRequiredService<AppDbContext>();

                var user = await context.Users
                    .FirstOrDefaultAsync(u => u.Username == username && u.Password == password);

                if (user != null)
                {
                    IsAdminLoggedIn = true;
                    NotifyStateChanged();
                    return true;
                }
            }

            return false;
        }

        public void Logout()
        {
            IsAdminLoggedIn = false;
            NotifyStateChanged();
        }

        private void NotifyStateChanged() => OnChange?.Invoke();
    }
}