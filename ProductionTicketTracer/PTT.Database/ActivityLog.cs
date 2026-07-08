using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PTT.DataContext
{
    public class ActivityLog
    {
        [Key]
        public int Id { get; set; }

        [Required]
        public int TicketId { get; set; }

        [Required]
        public string Note { get; set; } = string.Empty;

        [Required]
        [StringLength(100)]
        public string User { get; set; } = "System";

        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

        [ForeignKey("TicketId")]
        public virtual Ticket? Ticket { get; set; }
    }
}
