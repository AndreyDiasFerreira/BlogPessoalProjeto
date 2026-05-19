using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Text.Json.Serialization;

namespace BlogPessoal.Models
{
    public class Usuario
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        [Required(ErrorMessage = "O atributo Id é obrigatório.")]
        public long? Id { get; set; } // Alterado para long? aqui

        [Required(ErrorMessage = "O nome é obrigatório.")]
        [StringLength(100)]
        public string Nome { get; set; } = string.Empty;

        [Required(ErrorMessage = "O e-mail/usuário é obrigatório.")]
        [EmailAddress(ErrorMessage = "E-mail inválido.")]
        [StringLength(100)]
        public string UsuarioEmail { get; set; } = string.Empty;

        [Required(ErrorMessage = "A senha é obrigatória.")]
        [StringLength(255, MinimumLength = 8, ErrorMessage = "A senha deve ter no mínimo 8 caracteres.")]
        public string Senha { get; set; } = string.Empty;

        [StringLength(500)]
        public string? Foto { get; set; }

        [Required]
        [StringLength(50)]
        public string Tipo { get; set; } = "CONVIDADO"; // Ex: ADMIN, CRIADOR, CONVIDADO

        // Relacionamento 1:N - Um Usuário tem várias Postagens
        [JsonIgnore]
        public virtual ICollection<Postagem>? Postagens { get; set; }
    }
}