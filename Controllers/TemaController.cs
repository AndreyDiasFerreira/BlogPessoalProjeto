using BlogPessoal.Models;
using BlogPessoal.Repositories.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace BlogPessoal.Controllers
{
    [Route("api/temas")] // Ajustado para ficar no plural e manter o padrão das outras rotas
    [ApiController]
    [Authorize] // -> Protege todos os endpoints deste controlador por padrão
    public class TemaController : ControllerBase
    {
        private readonly ITemaRepository _repository;

        // O .NET injeta o repositório que foi registrado no Program.cs
        public TemaController(ITemaRepository repository)
        {
            _repository = repository;
        }

        [HttpGet]
        [AllowAnonymous] // -> Qualquer visitante pode listar os temas sem Token
        public async Task<ActionResult<IEnumerable<Tema>>> GetAll()
        {
            var temas = await _repository.BuscarTodosAsync();
            return Ok(temas);
        }

        [HttpGet("{id}")]
        [AllowAnonymous] // -> Qualquer visitante pode ver um tema específico sem Token
        public async Task<ActionResult<Tema>> GetById(long id)
        {
            var tema = await _repository.BuscarPorIdAsync(id);
            if (tema == null) return NotFound("Tema não encontrado.");
            return Ok(tema);
        }

        // --- ENDPOINTS PROTEGIDOS (Exigem o cabeçalho Authorization: Bearer {token}) ---

        [HttpPost]
        public async Task<ActionResult<Tema>> Post([FromBody] Tema tema)
        {
            await _repository.CriarAsync(tema);
            return CreatedAtAction(nameof(GetById), new { id = tema.Id }, tema);
        }

        [HttpPut]
        public async Task<ActionResult<Tema>> Put([FromBody] Tema tema)
        {
            var temaAtualizado = await _repository.AtualizarAsync(tema);
            if (temaAtualizado == null) return NotFound("Tema não encontrado para atualizar.");
            return Ok(temaAtualizado);
        }

        [HttpDelete("{id}")]
        public async Task<IActionResult> Delete(long id)
        {
            // Busca o tema antes para verificar se ele de fato existe no banco de dados
            var tema = await _repository.BuscarPorIdAsync(id);
            if (tema == null) return NotFound("Tema não encontrado para remover.");

            // Executa a exclusão sem tentar atribuir o retorno de Task a uma variável
            await _repository.DeletarAsync(id);

            return NoContent();
        }
    }
}