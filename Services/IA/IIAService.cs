using BlogPessoal.DTOs;

namespace BlogPessoal.Services
{
    public interface IIAService
    {
        // Contrato assíncrono exigido para gerar o resumo inteligente
        Task<ResultadoIA> GerarResumoAsync(string conteudo);
    }
}