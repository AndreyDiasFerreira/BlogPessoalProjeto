using System.Collections.Generic;
using System.Threading.Tasks;
using BlogPessoal.Data;
using BlogPessoal.Models;
using BlogPessoal.Repositories.Interfaces;
using Microsoft.EntityFrameworkCore;

namespace BlogPessoal.Repositories
{
    // Classe que implementa o contrato IUsuarioRepository usando o Entity Framework Core
    public class UsuarioRepository : IUsuarioRepository
    {
        private readonly AppDbContext _context;

        public UsuarioRepository(AppDbContext context)
        {
            _context = context;
        }

        // Procura e retorna todos os utilizadores registados na base de dados
        public async Task<IEnumerable<Usuario>> BuscarTodosAsync()
        {
            return await _context.Usuarios
                .AsNoTracking()
                .ToListAsync();
        }

        // Procura um utilizador específico através do seu ID único
        public async Task<Usuario?> BuscarPorIdAsync(long id)
        {
            return await _context.Usuarios
                .FirstOrDefaultAsync(u => u.Id == id);
        }

        // Procura um utilizador pelo seu e-mail (essencial para o fluxo de autenticação e login)
        public async Task<Usuario?> BuscarPorUsuarioAsync(string usuarioEmail)
        {
            return await _context.Usuarios
                .FirstOrDefaultAsync(u => u.UsuarioEmail == usuarioEmail);
        }

        // Regista um novo utilizador na base de dados MySQL
        public async Task<Usuario> CriarAsync(Usuario usuario)
        {
            await _context.Usuarios.AddAsync(usuario);
            await _context.SaveChangesAsync();
            return usuario;
        }

        // Atualiza os dados de um utilizador existente
        public async Task<Usuario?> AtualizarAsync(Usuario usuario)
        {
            // Validação de segurança exigida pelo SonarQube para garantir que o Id não é nulo
            if (usuario.Id == null) return null;

            // O ".Value" converte o 'long?' da Model para o 'long' exigido pelo BuscarPorIdAsync
            var usuarioLocalizado = await BuscarPorIdAsync(usuario.Id.Value);
            if (usuarioLocalizado == null) return null;

            // Atualiza os campos necessários na entidade monitorizada
            _context.Entry(usuarioLocalizado).CurrentValues.SetValues(usuario);
            await _context.SaveChangesAsync();

            return usuarioLocalizado;
        }

        // Remove um utilizador da base de dados com base no ID
        public async Task<bool> DeletarAsync(long id)
        {
            var usuarioLocalizado = await BuscarPorIdAsync(id);
            if (usuarioLocalizado == null) return false;

            _context.Usuarios.Remove(usuarioLocalizado);
            await _context.SaveChangesAsync();
            return true;
        }
    }
}