using BlogPessoal.Models;

namespace BlogPessoal.Repositories.Interfaces
{
    public interface ITemaRepository
    {
        Task<IEnumerable<Tema>> BuscarTodosAsync();
        Task<Tema?> BuscarPorIdAsync(long id);
        Task<Tema> CriarAsync(Tema tema);
        Task<Tema> AtualizarAsync(Tema tema);
        Task DeletarAsync(long id);
    }
}