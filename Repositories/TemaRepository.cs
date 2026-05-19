using BlogPessoal.Data;
using BlogPessoal.Models;
using BlogPessoal.Repositories.Interfaces;
using Microsoft.EntityFrameworkCore;

namespace BlogPessoal.Repositories
{
    public class TemaRepository : ITemaRepository
    {
        private readonly AppDbContext _context;

        public TemaRepository(AppDbContext context)
        {
            _context = context;
        }

        public async Task<IEnumerable<Tema>> BuscarTodosAsync()
        {
            return await _context.Temas.Include(t => t.Postagens).ToListAsync();
        }

        public async Task<Tema?> BuscarPorIdAsync(long id)
        {
            return await _context.Temas.Include(t => t.Postagens).FirstOrDefaultAsync(t => t.Id == id);
        }

        public async Task<Tema> CriarAsync(Tema tema)
        {
            await _context.Temas.AddAsync(tema);
            await _context.SaveChangesAsync();
            return tema;
        }

        public async Task<Tema> AtualizarAsync(Tema tema)
        {
            _context.Entry(tema).State = EntityState.Modified;
            await _context.SaveChangesAsync();
            return tema;
        }

        public async Task DeletarAsync(long id)
        {
            var tema = await BuscarPorIdAsync(id);
            if (tema != null)
            {
                _context.Temas.Remove(tema);
                await _context.SaveChangesAsync();
            }
        }
    }
}