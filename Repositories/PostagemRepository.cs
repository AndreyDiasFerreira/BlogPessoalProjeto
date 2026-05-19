using BlogPessoal.Data;
using BlogPessoal.Models;
using BlogPessoal.Repositories.Interfaces;
using Microsoft.EntityFrameworkCore;

namespace BlogPessoal.Repositories
{
    // Esta classe "assina" o contrato IPostagemRepository
    public class PostagemRepository : IPostagemRepository
    {
        private readonly AppDbContext _contexto;

        // Injeção de Dependência do Banco de Dados
        public PostagemRepository(AppDbContext contexto)
        {
            _contexto = contexto;
        }

        public async Task<IEnumerable<Postagem>> BuscarTodosAsync()
        {
            return await _contexto.Postagens
                .Include(p => p.Tema)    // Traz os dados do Tema junto
                .Include(p => p.Usuario) // Traz os dados do Usuário junto
                .ToListAsync();
        }

        public async Task<Postagem?> BuscarPorIdAsync(long id)
        {
            return await _contexto.Postagens
                .Include(p => p.Tema)
                .Include(p => p.Usuario)
                .FirstOrDefaultAsync(p => p.Id == id);
        }

        public async Task<Postagem> CriarAsync(Postagem postagem)
        {
            await _contexto.Postagens.AddAsync(postagem);
            await _contexto.SaveChangesAsync(); // Aqui é onde salva de verdade no banco
            return postagem;
        }

        public async Task<Postagem?> AtualizarAsync(Postagem postagem)
        {
            var postagemExistente = await _contexto.Postagens.FindAsync(postagem.Id);

            if (postagemExistente == null)
                return null;

            // Atualiza os campos básicos
            _contexto.Entry(postagemExistente).CurrentValues.SetValues(postagem);

            // Garante que os campos de IA também sejam atualizados se houver mudança
            postagemExistente.ResumoIA = postagem.ResumoIA;
            postagemExistente.TagsIA = postagem.TagsIA;
            postagemExistente.CategoriaIA = postagem.CategoriaIA;

            await _contexto.SaveChangesAsync();
            return postagemExistente;
        }

        public async Task DeletarAsync(long id)
        {
            var postagem = await _contexto.Postagens.FindAsync(id);
            if (postagem != null)
            {
                _contexto.Postagens.Remove(postagem);
                await _contexto.SaveChangesAsync();
            }
        }
    }
}