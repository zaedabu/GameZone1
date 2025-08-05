using Microsoft.EntityFrameworkCore;
using GameZone.Data;

namespace DatabaseTest;

class Program
{
    static async Task Main(string[] args)
    {
        Console.WriteLine("Testing GameZone Database Connection...");
        
        // اختبار الاتصال بقاعدة البيانات
        var connectionString = "Server=LAPTOP-TVT4RC5T\\SQLEXPRESS;Database=GameZone;Trusted_Connection=True;TrustServerCertificate=True;";

        var optionsBuilder = new DbContextOptionsBuilder<ApplicationDbContext>();
        optionsBuilder.UseSqlServer(connectionString, 
            sqlServerOptionsAction: sqlOptions =>
            {
                sqlOptions.EnableRetryOnFailure(
                    maxRetryCount: 5,
                    maxRetryDelay: TimeSpan.FromSeconds(30),
                    errorNumbersToAdd: null);
            });

        using var context = new ApplicationDbContext(optionsBuilder.Options);

        try
        {
            // اختبار الاتصال
            var canConnect = await context.Database.CanConnectAsync();
            Console.WriteLine($"Can connect to database: {canConnect}");
            
            if (canConnect)
            {
                // اختبار استعلام بسيط
                var categoriesCount = await context.Categories.CountAsync();
                Console.WriteLine($"Number of categories: {categoriesCount}");
                
                var devicesCount = await context.Devices.CountAsync();
                Console.WriteLine($"Number of devices: {devicesCount}");
                
                Console.WriteLine("✅ Database connection test successful!");
            }
            else
            {
                Console.WriteLine("❌ Cannot connect to database!");
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"❌ Error: {ex.Message}");
            Console.WriteLine($"Stack trace: {ex.StackTrace}");
        }
        
        Console.WriteLine("Press any key to exit...");
        Console.ReadKey();
    }
} 