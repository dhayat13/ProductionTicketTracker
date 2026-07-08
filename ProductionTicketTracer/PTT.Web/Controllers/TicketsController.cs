using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using PTT.DataContext;
using PTT.Models.ViewModels;
using PTT.Provider;
using System.Security.Claims;

namespace PTT.Web.Controllers
{
    [Authorize]
    public class TicketsController : Controller
    {
        private readonly TicketProvider _provider;

        public TicketsController(TicketProvider provider)
        {
            _provider = provider;
        }

        // 1. LIST TIKET (INDEX)
        public async Task<IActionResult> Index()
        {
            string username = User.Identity?.Name ?? "";
            string role = User.FindFirst(ClaimTypes.Role)?.Value ?? "User";

            var entities = await _provider.GetTicketsByRoleAsync(username, role);

            var viewModel = entities.Select(t => new TicketListViewModel
            {
                Id = t.Id,
                Title = t.Title,
                ApplicationName = t.ApplicationName,
                Status = t.Status,
                AssignedDeveloper = t.AssignedDeveloper,
                CreatedAt = t.CreatedAt,
                CreatedBy = t.CreatedBy
            }).ToList();

            return View(viewModel);
        }

        // 2. DETAIL TIKET (DETAILS)
        public async Task<IActionResult> Details(int id)
        {
            string username = User.Identity?.Name ?? "";
            string role = User.FindFirst(ClaimTypes.Role)?.Value ?? "User";

            var ticket = await _provider.GetTicketDetailsWithAuthAsync(id, username, role);
            if (ticket == null) return RedirectToAction("AccessDenied", "Account");

            var devLookup = await _provider.GetDeveloperLookupAsync();

            var viewModel = new TicketDetailsViewModel
            {
                Id = ticket.Id,
                Title = ticket.Title,
                Description = ticket.Description,
                ApplicationName = ticket.ApplicationName,
                Status = ticket.Status,
                AssignedDeveloper = ticket.AssignedDeveloper,
                CreatedAt = ticket.CreatedAt,
                CreatedBy = ticket.CreatedBy,
                RootCause = ticket.RootCause,
                Resolution = ticket.Resolution,
                CurrentUserRole = role,
                ActivityLogs = ticket.ActivityLogs.Select(l => new ActivityLogViewModel
                {
                    Note = l.Note,
                    User = l.User,
                    CreatedAt = l.CreatedAt
                }).ToList(),

                SelectableDevelopers = devLookup.Select(d => new DeveloperLookUpViewModel
                {
                    Username = d.Key,
                    FullName = d.Value
                }).ToList()
            };

            return View(viewModel);
        }

        // 3. CREATE (GET)
        [HttpGet]
        public async Task<IActionResult> Create()
        {
            ViewBag.ApplicationList = await _provider.GetAllApplicationNamesAsync();
            return View(new TicketCreateViewModel());
        }

        // 4. SUBMIT TIKET BARU
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create(TicketCreateViewModel model)
        {
            if (!ModelState.IsValid) return View(model);

            string username = User.Identity?.Name ?? "System";

            var ticketEntity = new Ticket
            {
                Title = model.Title,
                Description = model.Description,
                ApplicationName = model.ApplicationName,
                CreatedBy = username
            };

            await _provider.CreateTicketAsync(ticketEntity, username);
            return RedirectToAction(nameof(Index));
        }

        // 5. UPDATE WORKFLOW & ASSIGNMENT
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> UpdateWorkflow(int id, string status, string? assignedDeveloper, string? rootCause, string? resolution)
        {
            string username = User.Identity?.Name ?? "System";

            if (status == "Resolved" && (string.IsNullOrWhiteSpace(rootCause) || string.IsNullOrWhiteSpace(resolution)))
            {
                TempData["Error"] = "Root Cause and Resolution must be filled in when the status is changed to Resolved!";
                return RedirectToAction(nameof(Details), new { id });
            }

            await _provider.UpdateWorkflowAsync(id, status, assignedDeveloper, rootCause, resolution, username);
            TempData["Success"] = "The ticket workflow has been successfully updated.";
            return RedirectToAction(nameof(Details), new { id });
        }

        // 6. TAMBAH KOMENTAR (POST)
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> AddComment(int ticketId, string comment)
        {
            string username = User.Identity?.Name ?? "System";
            if (!string.IsNullOrWhiteSpace(comment))
            {
                await _provider.AddCommentAsync(ticketId, comment, username);
            }
            return RedirectToAction(nameof(Details), new { id = ticketId });
        }
    }
}
