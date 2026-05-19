using System.Text;
using System.Text.Json;
using System.Net.Http;
using System.Threading.Tasks;
using Microsoft.Extensions.Configuration;
using BlogPessoal.DTOs;

namespace BlogPessoal.Services.IA
{
    public class GeminiService : IIAService
    {
        private readonly HttpClient _httpClient;
        private readonly string _apiKey;

        // Constante para evitar repetição de literais strings ("Geral")
        private const string CategoriaPadrao = "Geral";

        // Instância estática e reutilizável para opções de serialização JSON
        private static readonly JsonSerializerOptions _jsonOptions = new JsonSerializerOptions
        {
            PropertyNameCaseInsensitive = true
        };

        public GeminiService(HttpClient httpClient, IConfiguration configuration)
        {
            _httpClient = httpClient;
            // Busca a chave configurada de forma segura no seu appsettings.json
            _apiKey = configuration["Gemini:ApiKey"] ?? string.Empty;
        }

        public async Task<ResultadoIA> GerarResumoAsync(string conteudo)
        {
            if (string.IsNullOrWhiteSpace(_apiKey))
            {
                return new ResultadoIA
                {
                    Resumo = "Chave de API do Gemini não configurada.",
                    Tags = "Erro, Configuração",
                    Categoria = CategoriaPadrao
                };
            }

            // Modelo oficial do Gemini ideal para geração rápida de textos e resumos
            var url = $"https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key={_apiKey}";

            // Prompt rigoroso para garantir que a IA retorne apenas o JSON puro, sem marcações markdown ```json
            var prompt = "Analise o texto a seguir e forneça um resumo curto de até duas linhas, " +
                         "três palavras-chave (tags) separadas por vírgula e sugira uma categoria ideal. " +
                         "A sua resposta DEVE ser estritamente um objeto JSON válido, sem formatações Markdown (não use aspas triplas de código ou blocs markdown) e sem quebras de linha fora das strings, contendo exatamente as propriedades: " +
                         "'resumo', 'tags' e 'categoria'.\n\n" +
                         $"Texto para análise: {conteudo}";

            var requestBody = new
            {
                contents = new[]
                {
                    new { parts = new[] { new { text = prompt } } }
                }
            };

            var jsonRequest = JsonSerializer.Serialize(requestBody);
            var content = new StringContent(jsonRequest, Encoding.UTF8, "application/json");

            try
            {
                var response = await _httpClient.PostAsync(url, content);

                if (!response.IsSuccessStatusCode)
                {
                    return new ResultadoIA
                    {
                        Resumo = "Falha de conexão com a API de Inteligência Artificial.",
                        Tags = "Erro, API",
                        Categoria = CategoriaPadrao
                    };
                }

                var jsonResponse = await response.Content.ReadAsStringAsync();

                using var doc = JsonDocument.Parse(jsonResponse);
                var textResponse = doc.RootElement
                    .GetProperty("candidates")[0]
                    .GetProperty("content")
                    .GetProperty("parts")[0]
                    .GetProperty("text")
                    .GetString()?.Trim() ?? string.Empty;

                // Limpa possíveis marcações de markdown adicionadas acidentalmente pela IA
                if (textResponse.StartsWith("```"))
                {
                    textResponse = textResponse.Replace("```json", "").Replace("```", "").Trim();
                }

                // Deserializa a resposta estruturada reutilizando a instância estática de opções
                var dadosIa = JsonSerializer.Deserialize<ResultadoIAResposta>(textResponse, _jsonOptions);

                return new ResultadoIA
                {
                    Resumo = dadosIa?.Resumo ?? "Não foi possível gerar o resumo.",
                    Tags = dadosIa?.Tags ?? CategoriaPadrao,
                    Categoria = dadosIa?.Categoria ?? "Tecnologia"
                };
            }
            catch
            {
                return new ResultadoIA
                {
                    Resumo = "Erro interno ao processar e tratar os dados gerados pela IA.",
                    Tags = "Erro, Sistema",
                    Categoria = CategoriaPadrao
                };
            }
        }

        // Classe interna auxiliar marcada como 'sealed' para melhor desempenho e intenção de design
        private sealed class ResultadoIAResposta
        {
            public string Resumo { get; set; } = string.Empty;
            public string Tags { get; set; } = string.Empty;
            public string Categoria { get; set; } = string.Empty;
        }
    }
}