using BlogPessoal.DTOs;
using BlogPessoal.Services;
using BlogPessoal.Services.IA;
using Microsoft.AspNetCore.Mvc;
using System.Threading.Tasks;

namespace BlogPessoal.Controllers
{
    [Route("api/ia")]
    [ApiController]
    public class IAController : ControllerBase
    {
        private readonly IIAService _iaService;

        // O ASP.NET Core injeta automaticamente o serviço de IA registrado no Program.cs
        public IAController(IIAService iaService)
        {
            _iaService = iaService;
        }

        // Endpoint exclusivo exigido pelo documento do estágio para testar o resumo da IA isoladamente
        [HttpPost("resumir")]
        public async Task<ActionResult<ResultadoIA>> Resumir([FromBody] RequestTexto request)
        {
            if (string.IsNullOrWhiteSpace(request.Texto))
            {
                return BadRequest("O texto para o resumo não pode estar vazio.");
            }

            var resultado = await _iaService.GerarResumoAsync(request.Texto);
            return Ok(resultado);
        }
    }

    // Classe auxiliar de DTO para receber o payload de texto limpo
    public class RequestTexto
    {
        public string Texto { get; set; } = string.Empty;
    }
}