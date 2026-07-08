using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PTT.Models.ViewModels
{
    public class TicketDetailsViewModel
    {
        public int Id { get; set; }
        public string Title { get; set; } = string.Empty;
        public string ApplicationName { get; set; } = string.Empty;
        public string Description { get; set; } = string.Empty;
        public string Status { get; set; } = string.Empty;
        public string? AssignedDeveloper { get; set; }
        public DateTime CreatedAt { get; set; }
        public string CreatedBy { get; set; } = string.Empty;
        public string? RootCause { get; set; }
        public string? Resolution { get; set; }

        public List<ActivityLogViewModel> ActivityLogs { get; set; } = new();

        public List<DeveloperLookUpViewModel> SelectableDevelopers { get; set; } = new();
        public string CurrentUserRole { get; set; } = "User";
    }

    public class ActivityLogViewModel
    {
        public string Note { get; set; } = string.Empty;
        public string User { get; set; } = string.Empty;
        public DateTime CreatedAt { get; set; }
    }
}
