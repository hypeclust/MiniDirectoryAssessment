using System.Net;
using System.Net.NetworkInformation;
using System.Net.Sockets;
using Backend_API.Data;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowAll",
        policy => policy.AllowAnyOrigin()
            .AllowAnyHeader()
            .AllowAnyMethod());
});

builder.Services.AddSingleton<IEmployeeStore, EmployeeStore>();
builder.Services.AddControllers();

builder.WebHost.ConfigureKestrel(options =>
{
    options.ListenAnyIP(5150);
});

var app = builder.Build();

app.Use(async (context, next) =>
{
    var request = context.Request;
    Console.WriteLine($"[{DateTime.Now:HH:mm:ss}] {request.Method} {request.Path}{request.QueryString}");
    Console.WriteLine($"  From: {context.Connection.RemoteIpAddress}");
    Console.WriteLine($"  User-Agent: {request.Headers["User-Agent"]}");
    
    await next();
    
    var response = context.Response;
    Console.WriteLine($"  Response: {response.StatusCode}");
});

app.UseCors("AllowAll");

app.UseAuthorization();

app.MapControllers();

var port = "5150";
try
{
    var urls = Environment.GetEnvironmentVariable("ASPNETCORE_URLS");
    if (!string.IsNullOrEmpty(urls))
    {
        var firstUrl = urls.Split(';').FirstOrDefault();
        if (!string.IsNullOrEmpty(firstUrl))
        {
            var uri = new Uri(firstUrl);
            port = uri.Port.ToString();
        }
    }
}
catch
{
    // Use default port
    Console.WriteLine("Error getting network interfaces");
    port = "5150";
}

var localhostUrl = $"http://localhost:{port}";
var networkUrls = GetLocalNetworkIPs()
    .Select(ip => $"http://{ip}:{port}")
    .ToList();

Console.WriteLine();
Console.WriteLine("==========================================");
Console.WriteLine("  API Server is running!");
Console.WriteLine("==========================================");
Console.WriteLine($"  Local:   {localhostUrl}");
if (networkUrls.Any())
{
    Console.WriteLine($"  Network: {string.Join(", ", networkUrls)}");
    Console.WriteLine();
    Console.WriteLine("  Use one of the network URLs above for your Flutter app:");
    Console.WriteLine($"  flutter run --dart-define=API_BASE_URL={networkUrls.First()}");
}
else
{
    Console.WriteLine("  Network: (No network interfaces found)");
}
Console.WriteLine("==========================================");
Console.WriteLine();

app.Run();

static IEnumerable<string> GetLocalNetworkIPs()
{
    var networkIPs = new List<string>();
    
    try
    {
        var networkInterfaces = NetworkInterface.GetAllNetworkInterfaces()
            .Where(ni => ni.OperationalStatus == OperationalStatus.Up
                      && ni.NetworkInterfaceType != NetworkInterfaceType.Loopback);

        foreach (var networkInterface in networkInterfaces)
        {
            var ipProperties = networkInterface.GetIPProperties();
            var addresses = ipProperties.UnicastAddresses
                .Where(addr => addr.Address.AddressFamily == AddressFamily.InterNetwork
                            && !IPAddress.IsLoopback(addr.Address))
                .Select(addr => addr.Address.ToString());

            networkIPs.AddRange(addresses);
        }
    }
    catch
    {
        Console.WriteLine("Error getting network interfaces");
    }

    return networkIPs.Distinct();
}


