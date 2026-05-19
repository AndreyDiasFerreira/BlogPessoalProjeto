using BlogPessoal.Models;
using BlogPessoal.Repositories.Interfaces;
using BlogPessoal.Services;
using BlogPessoal.Services.IA;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace BlogPessoal.Controllers
{
    [Route("api/postagens")]
    [ApiController]
    [Authorize] // -> Protege todos os endpoints deste controlador por padrão
    public class PostagemController : ControllerBase
    {
        private readonly IPostagemRepository _repository;
        private readonly IIAService _iaService;

        // O ASP.NET Core injeta a Interface IIAService (Gemini) e o Repositório
        public PostagemController(IPostagemRepository repository, IIAService iaService)
        {
            _repository = repository;
            _iaService = iaService;
        }

        [HttpGet]
        [AllowAnonymous] // -> Qualquer visitante pode listar todas as postagens sem Token
        public async Task<ActionResult<IEnumerable<Postagem>>> GetAll()
        {
            var postagens = await _repository.BuscarTodosAsync();
            return Ok(postagens);
        }

        [HttpGet("{id}")]
        [AllowAnonymous] // -> Qualquer visitante pode ver os detalhes de um post sem Token
        public async Task<ActionResult<Postagem>> GetById(long id)
        {
            var postagem = await _repository.BuscarPorIdAsync(id);
            if (postagem == null) return NotFound("Postagem não encontrada.");
            return Ok(postagem);
        }

        [HttpGet("filtro")]
        [AllowAnonymous] // -> O filtro de buscas por autor ou tema também fica público
        public async Task<ActionResult<IEnumerable<Postagem>>> GetByFiltro([FromQuery] long? autor, [FromQuery] long? tema)
        {
            var postagens = await _repository.BuscarTodosAsync();

            if (autor.HasValue)
            {
                postagens = postagens.Where(p => p.UsuarioId == autor.Value);
            }

            if (tema.HasValue)
            {
                postagens = postagens.Where(p => p.TemaId == tema.Value);
            }

            return Ok(postagens);
        }

        // --- ENDPOINTS PROTEGIDOS (Exigem cabeçalho Authorization: Bearer {token}) ---

        [HttpPost]
        public async Task<ActionResult<Postagem>> Post([FromBody] Postagem postagem)
        {
            try
            {
                // 1. Chama a IA do Gemini para gerar inteligência sobre o texto
                var resultadoIA = await _iaService.GerarResumoAsync(postagem.Texto);

                // 2. Preenche os novos campos de IA exigidos pelo estágio antes de salvar
                postagem.ResumoIA = resultadoIA.Resumo;
                postagem.TagsIA = resultadoIA.Tags;
                postagem.CategoriaIA = resultadoIA.Categoria;

                // 3. Salva no banco de dados MySQL
                var novaPostagem = await _repository.CriarAsync(postagem);
                return CreatedAtAction(nameof(GetById), new { id = novaPostagem.Id }, novaPostagem);
            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Erro interno ao processar a postagem: {ex.Message}");
            }
        }

        [HttpPut("{id}")]
        public async Task<ActionResult<Postagem>> Put(long id, [FromBody] Postagem postagem)
        {
            if (id != postagem.Id) return BadRequest("IDs divergentes.");

            // Atualiza o conteúdo da IA caso o texto tenha sido alterado na edição
            var resultadoIA = await _iaService.GerarResumoAsync(postagem.Texto);
            postagem.ResumoIA = resultadoIA.Resumo;
            postagem.TagsIA = resultadoIA.Tags;
            postagem.CategoriaIA = resultadoIA.Categoria;

            var postagemAtualizada = await _repository.AtualizarAsync(postagem);
            if (postagemAtualizada == null) return NotFound("Postagem não encontrada para atualizar.");

            return Ok(postagemAtualizada);
        }

        [HttpDelete("{id}")]
        public async Task<IActionResult> Delete(long id)
        {
            var postagem = await _repository.BuscarPorIdAsync(id);
            if (postagem == null) return NotFound("Postagem não encontrada.");

            await _repository.DeletarAsync(id);
            return NoContent();
        }
    }
}