using System.ComponentModel.DataAnnotations;

namespace BlogPessoal.DTOs
{
    // Classe auxiliar exigida pelo documento para o fluxo de autenticação e retorno do Token
    public class UsuarioLogin
    {
        [Required(ErrorMessage = "O atributo Id é obrigatório.")]
        public long? Id { get; set; } // Alterado para long?

        public string Nome { get; set; } = string.Empty;
        public string UsuarioEmail { get; set; } = string.Empty;
        public string Senha { get; set; } = string.Empty;
        public string? Foto { get; set; }
        public string Token { get; set; } = string.Empty;
    }
}