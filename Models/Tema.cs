using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Text.Json.Serialization;

namespace BlogPessoal.Models
{
    public class Tema
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        [Required(ErrorMessage = "O atributo Id é obrigatório.")]
        public long? Id { get; set; }

        [Required(ErrorMessage = "A descrição do tema é obrigatória.")]
        [StringLength(255)]
        public string Descricao { get; set; } = string.Empty;

        // Relacionamento 1:N - Um Tema tem várias Postagens
        [JsonIgnore]
        public virtual ICollection<Postagem>? Postagens { get; set; }
    }
}