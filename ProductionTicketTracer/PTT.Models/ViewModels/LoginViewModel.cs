using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PTT.Models.ViewModels
{
    public class LoginViewModel
    {
        [Required(ErrorMessage = "Username tidak boleh kosong!")]
        public string Username { get; set; } = string.Empty;

        [Required(ErrorMessage = "Password tidak boleh kosong!")]
        [DataType(DataType.Password)]
        public string Password { get; set; } = string.Empty;

        public string? ReturnUrl { get; set; }
    }
}
