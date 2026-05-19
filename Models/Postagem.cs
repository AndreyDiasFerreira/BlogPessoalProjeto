using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace BlogPessoal.Models
{
    public class Postagem
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        [Required(ErrorMessage = "O atributo Id é obrigatório.")]
        public long? Id { get; set; } // Alterado para long?

        [Required(ErrorMessage = "O título é obrigatório.")]
        [StringLength(100)]
        public string Titulo { get; set; } = string.Empty;

        [Required(ErrorMessage = "O texto é obrigatório.")]
        [StringLength(1000)]
        public string Texto { get; set; } = string.Empty;

        [DataType(DataType.DateTime)]
        public DateTime Data { get; set; } = DateTime.UtcNow;

        // --- CAMPOS EXIGIDOS PELO DESAFIO DE IA ---
        public string? ResumoIA { get; set; }
        public string? TagsIA { get; set; }
        public string? CategoriaIA { get; set; }
        // ------------------------------------------

        // Relacionamento com Tema
        [ForeignKey("TemaId")]
        [Required(ErrorMessage = "O identificador do Tema é obrigatório.")]
        public long? TemaId { get; set; } // Alterado para long?
        public virtual Tema? Tema { get; set; }

        // Relacionamento com Usuário
        [ForeignKey("UsuarioId")]
        [Required(ErrorMessage = "O identificador do Usuário é obrigatório.")]
        public long? UsuarioId { get; set; } // Alterado para long?
        public virtual Usuario? Usuario { get; set; }
    }
}