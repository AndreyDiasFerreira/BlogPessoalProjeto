using System.Collections.Generic;
using System.Threading.Tasks;
using BlogPessoal.Models;

namespace BlogPessoal.Repositories.Interfaces
{
    // Interface que define o contrato de persistência para a entidade Usuario
    public interface IUsuarioRepository
    {
        // Retorna todos os usuários cadastrados
        Task<IEnumerable<Usuario>> BuscarTodosAsync();

        // Busca um usuário pelo seu ID único
        Task<Usuario?> BuscarPorIdAsync(long id);

        // Busca um usuário pelo e-mail (essencial para autenticação no Canvas)
        Task<Usuario?> BuscarPorUsuarioAsync(string usuarioEmail);

        // Cadastra um novo usuário no banco de dados MySQL
        Task<Usuario> CriarAsync(Usuario usuario);

        // Atualiza os dados cadastrais de um usuário
        Task<Usuario?> AtualizarAsync(Usuario usuario);

        // Remove um usuário pelo ID
        Task<bool> DeletarAsync(long id);
    }
}