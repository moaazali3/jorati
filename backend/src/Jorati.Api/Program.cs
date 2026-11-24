using System.Text;
using System.Text.Json.Serialization;
using Jorati.Api.Middleware;
using Jorati.Api.Services;
using Jorati.Application;
using Jorati.Application.Common.Interfaces;
using Jorati.Infrastructure;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using Scalar.AspNetCore;

var builder = WebApplication.CreateBuilder(args);

// 1. Layer Dependencies
builder.Services.AddApplication();
builder.Services.AddInfrastructure(builder.Configuration);

// 2. HTTP & Current User
builder.Services.AddHttpContextAccessor();
builder.Services.AddScoped<ICurrentUserService, CurrentUserService>();

// 3. Controllers with JSON options
builder.Services.AddControllers()
    .AddJsonOptions(options =>
    {
        options.JsonSerializerOptions.Converters.Add(new JsonStringEnumConverter());
        options.JsonSerializerOptions.DefaultIgnoreCondition = JsonIgnoreCondition.WhenWritingNull;
    });

// 4. JWT Authentication
var jwtSecret = builder.Configuration["Jwt:Secret"] ?? "DEV_ONLY_JWT_SECRET_CHANGE_IN_PRODUCTION_32CHARS!";
var jwtIssuer = builder.Configuration["Jwt:Issuer"] ?? "JoratiServer";
var jwtAudience = builder.Configuration["Jwt:Audience"] ?? "JoratiMobileApp";

builder.Services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(options =>
    {
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuer = true,
            ValidateAudience = true,
            ValidateLifetime = true,
            ValidateIssuerSigningKey = true,
            ValidIssuer = jwtIssuer,
            ValidAudience = jwtAudience,
            IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtSecret)),
            ClockSkew = TimeSpan.Zero
        };
    });

builder.Services.AddAuthorization();

// 5. CORS for Flutter Mobile & Web Client
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowAllMobile", policy =>
    {
        policy.AllowAnyOrigin()
              .AllowAnyHeader()
              .AllowAnyMethod();
    });
});

// 6. OpenAPI & Scalar API Documentation
builder.Services.AddOpenApi();
builder.Services.AddHealthChecks();

var app = builder.Build();

// Auto-apply EF Core Migrations on startup
using (var scope = app.Services.CreateScope())
{
    var services = scope.ServiceProvider;
    try
    {
        var context = services.GetRequiredService<Jorati.Infrastructure.Persistence.ApplicationDbContext>();
        if (context.Database.IsRelational())
        {
            context.Database.Migrate();
        }
    }
    catch (Exception ex)
    {
        var logger = services.GetRequiredService<ILogger<Program>>();
        logger.LogError(ex, "An error occurred while applying EF Core database migrations on startup.");
    }
}

// Middleware Pipeline
app.UseMiddleware<ExceptionHandlingMiddleware>();

app.UseDefaultFiles();
app.UseStaticFiles();

var enableScalar = app.Environment.IsDevelopment() || 
                   builder.Configuration.GetValue<bool>("EnableScalar", true);

if (enableScalar)
{
    app.MapOpenApi();
    app.MapScalarApiReference(options =>
    {
        options.WithTitle("Jorati API Reference")
               .WithTheme(ScalarTheme.Moon);
    });
}

app.UseCors("AllowAllMobile");

app.MapHealthChecks("/health");

app.UseAuthentication();
app.UseAuthorization();

app.MapControllers();

app.Run();
