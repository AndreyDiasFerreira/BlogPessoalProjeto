using System;
using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using System.Threading.Tasks;
using BlogPessoal.DTOs;
using BlogPessoal.Models;
using BlogPessoal.Repositories.Interfaces;
using Microsoft.AspNetCore.Identity;
using Microsoft.Extensions.Configuration;
using Microsoft.IdentityModel.Tokens;

namespace BlogPessoal.Services
{
    public class AuthService : IAuthService
    {
        private readonly IUsuarioRepository _usuarioRepository;
        private readonly IConfiguration _configuration;
        private readonly PasswordHasher<Usuario> _passwordHasher;

        public AuthService(IUsuarioRepository usuarioRepository, IConfiguration configuration)
        {
            _usuarioRepository = usuarioRepository;
            _configuration = configuration;
            _passwordHasher = new PasswordHasher<Usuario>();
        }

        public async Task<Usuario?> CadastrarUsuarioAsync(Usuario usuario)
        {
            // Valida se o utilizador já existe antes de o registar pelo e-mail
            var buscaUsuario = await _usuarioRepository.BuscarPorUsuarioAsync(usuario.UsuarioEmail);
            if (buscaUsuario != null) return null;

            // Encripta a palavra-passe do utilizador usando PasswordHasher (exigência de segurança do estágio)
            usuario.Senha = _passwordHasher.HashPassword(usuario, usuario.Senha);

            return await _usuarioRepository.CriarAsync(usuario);
        }

        public async Task<UsuarioLogin?> AutenticarUsuarioAsync(UsuarioLogin usuarioLogin)
        {
            // Procura o utilizador na base de dados pelo e-mail
            var buscaUsuario = await _usuarioRepository.BuscarPorUsuarioAsync(usuarioLogin.UsuarioEmail);
            if (buscaUsuario == null) return null;

            // Verifica se a palavra-passe enviada bate com a palavra-passe encriptada da base de dados
            var resultadoSenha = _passwordHasher.VerifyHashedPassword(buscaUsuario, buscaUsuario.Senha, usuarioLogin.Senha);
            if (resultadoSenha == PasswordVerificationResult.Failed) return null;

            // Se as credenciais estiverem corretas, preenche o DTO e gera o Token JWT
            usuarioLogin.Id = buscaUsuario.Id;
            usuarioLogin.Nome = buscaUsuario.Nome;
            usuarioLogin.Foto = buscaUsuario.Foto;
            usuarioLogin.Token = "Bearer " + GerarToken(buscaUsuario);
            usuarioLogin.Senha = string.Empty; // Limpa a palavra-passe por segurança

            return usuarioLogin;
        }

        // Método privado responsável por gerar o token JWT com claims e tempo de expiração
        private string GerarToken(Usuario usuario)
        {
            var tokenHandler = new JwtSecurityTokenHandler();

            // Procura o segredo JWT no ficheiro appsettings.json. Se não achar, usa uma chave robusta padrão de fallback
            var jwtSecret = _configuration["Jwt:Secret"] ?? "ChaveSegredoSuperForteEGrandeDe32CaracteresBlogPessoal";
            var key = Encoding.ASCII.GetBytes(jwtSecret);

            // Garante uma conversão segura do ID nulo/anulável para string
            var userIdString = usuario.Id?.ToString() ?? string.Empty;

            var tokenDescriptor = new SecurityTokenDescriptor
            {
                Subject = new ClaimsIdentity(new[]
                {
                    // Proteção com ?? string.Empty para zerar o alerta de possível argumento nulo do SonarQube
                    new Claim(ClaimTypes.Name, usuario.UsuarioEmail ?? string.Empty),
                    new Claim(ClaimTypes.NameIdentifier, userIdString),
                    new Claim(ClaimTypes.Role, usuario.Tipo ?? string.Empty) // Role baseado no tipo do utilizador (ex: ADMIN, CRIADOR, CONVIDADO)
                }),
                Expires = DateTime.UtcNow.AddHours(2), // O Token seguro expira em 2 horas
                SigningCredentials = new SigningCredentials(new SymmetricSecurityKey(key), SecurityAlgorithms.HmacSha256Signature)
            };

            var token = tokenHandler.CreateToken(tokenDescriptor);
            return tokenHandler.WriteToken(token);
        }
    }
}