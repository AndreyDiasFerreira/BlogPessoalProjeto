using BlogPessoal.Models;

namespace BlogPessoal.Repositories.Interfaces
{
    public interface IPostagemRepository
    {
        Task<IEnumerable<Postagem>> BuscarTodosAsync();
        Task<Postagem?> BuscarPorIdAsync(long id);
        Task<Postagem> CriarAsync(Postagem postagem);
        Task<Postagem?> AtualizarAsync(Postagem postagem);
        Task DeletarAsync(long id);
    }
}