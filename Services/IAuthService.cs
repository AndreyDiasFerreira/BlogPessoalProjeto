using BlogPessoal.Models;
using BlogPessoal.DTOs;
using System.Threading.Tasks;

namespace BlogPessoal.Services
{
    // Interface que define o contrato para as regras de negócio de segurança e autenticação do sistema
    public interface IAuthService
    {
        // Regista um novo utilizador no sistema com a palavra-passe devidamente encriptada
        Task<Usuario?> CadastrarUsuarioAsync(Usuario usuario);

        // Valida as credenciais de login do utilizador e, se estiverem corretas, gera o Token JWT correspondente
        Task<UsuarioLogin?> AutenticarUsuarioAsync(UsuarioLogin usuarioLogin);
    }
}