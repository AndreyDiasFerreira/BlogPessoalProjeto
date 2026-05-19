using System.Text;
using BlogPessoal.Data;
using BlogPessoal.Repositories;
using BlogPessoal.Repositories.Interfaces;
using BlogPessoal.Services;
using BlogPessoal.Services.IA;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.IdentityModel.Tokens;
using Microsoft.EntityFrameworkCore;
using Microsoft.OpenApi.Models;

var builder = WebApplication.CreateBuilder(args);

// 1. Configuração da Base de Dados MySQL (Pomelo Entity Framework Core)
var connectionString = builder.Configuration.GetConnectionString("DefaultConnection");
builder.Services.AddDbContext<AppDbContext>(options =>
    options.UseMySql(connectionString, ServerVersion.AutoDetect(connectionString)));

// 2. Registo de Repositórios e Serviços (Contentor de Injeção de Dependência)
builder.Services.AddScoped<IPostagemRepository, PostagemRepository>();
builder.Services.AddScoped<ITemaRepository, TemaRepository>();
builder.Services.AddScoped<IUsuarioRepository, UsuarioRepository>();

// --- REGISTO DOS SERVIÇOS DE INTELIGÊNCIA ARTIFICIAL E AUTENTICAÇÃO ---
builder.Services.AddHttpClient();
builder.Services.AddScoped<IIAService, GeminiService>();
builder.Services.AddScoped<IAuthService, AuthService>();
// ---------------------------------------------------------------------

// --- CONFIGURAÇÃO DE CORS (Cross-Origin Resource Sharing) ---
builder.Services.AddCors(options =>
{
    options.AddPolicy("BlogPessoalPolicy", policy =>
    {
        policy.AllowAnyOrigin()   // Permite pedidos de qualquer origem (ideal para desenvolvimento)
              .AllowAnyMethod()   // Permite todos os métodos HTTP (GET, POST, PUT, DELETE, etc.)
              .AllowAnyHeader();  // Permite todos os cabeçalhos (incluindo Authorization para JWT)
    });
});
// ------------------------------------------------------------

// 3. Configuração do Middleware de Autenticação JWT (Requisito de Segurança do Estágio)
var jwtSecret = builder.Configuration["Jwt:Secret"] ?? "ChaveSegredoSuperForteEGrandeDe32CaracteresBlogPessoal";
var key = Encoding.ASCII.GetBytes(jwtSecret);
builder.Services.AddAuthentication(options =>
{
    options.DefaultAuthenticateScheme = JwtBearerDefaults.AuthenticationScheme;
    options.DefaultChallengeScheme = JwtBearerDefaults.AuthenticationScheme;
})
.AddJwtBearer(options =>
{
    options.RequireHttpsMetadata = false;
    options.SaveToken = true;
    options.TokenValidationParameters = new TokenValidationParameters
    {
        ValidateIssuerSigningKey = true,
        IssuerSigningKey = new SymmetricSecurityKey(key),
        ValidateIssuer = false,
        ValidateAudience = false
    };
});

// 4. Configuração dos Serviços do ASP.NET Core
builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();

// Configuração avançada do Swagger para permitir a injeção do Token Bearer nos testes
builder.Services.AddSwaggerGen(options =>
{
    options.SwaggerDoc("v1", new OpenApiInfo { Title = "Blog Pessoal API", Version = "v1" });

    options.AddSecurityDefinition("Bearer", new OpenApiSecurityScheme
    {
        In = ParameterLocation.Header,
        Description = "Insira o token JWT desta forma: Bearer {seu_token}",
        Name = "Authorization",
        Type = SecuritySchemeType.ApiKey,
        BearerFormat = "JWT",
        Scheme = "Bearer"
    });

    options.AddSecurityRequirement(new OpenApiSecurityRequirement
    {
        {
            new OpenApiSecurityScheme
            {
                Reference = new OpenApiReference
                {
                    Type = ReferenceType.SecurityScheme,
                    Id = "Bearer"
                }
            },
            Array.Empty<string>()
        }
    });
});

var app = builder.Build();

// 5. Configuração do Pipeline de Execução (Middleware)
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();

// --- ATIVAÇÃO DO CORS (Deve ser colocado antes da autenticação!) ---
app.UseCors("BlogPessoalPolicy");
// -------------------------------------------------------------------

// --- ATIVAÇÃO DOS MIDDLEWARES DE SEGURANÇA (A ordem exata é obrigatória) ---
app.UseAuthentication(); // Autenticação sempre ANTES da Autorização
app.UseAuthorization();
// --------------------------------------------------------------------------

app.MapControllers();

// Alterado para inicialização assíncrona exigida pelo SonarQube
await app.RunAsync();