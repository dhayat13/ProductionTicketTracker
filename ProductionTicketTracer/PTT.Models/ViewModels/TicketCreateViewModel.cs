using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PTT.Models.ViewModels
{
    public class TicketCreateViewModel
    {
        [Required(ErrorMessage = "Judul tiket (Title) wajib diisi!")]
        [StringLength(150, ErrorMessage = "Judul tidak boleh lebih dari 150 karakter.")]
        public string Title { get; set; } = string.Empty;

        [Required(ErrorMessage = "Nama aplikasi yang bermasalah wajib dipilih!")]
        [Display(Name = "Nama Aplikasi")]
        public string ApplicationName { get; set; } = string.Empty;

        [Required(ErrorMessage = "Deskripsi masalah (Description) wajib diisi!")]
        public string Description { get; set; } = string.Empty;
    }
}
