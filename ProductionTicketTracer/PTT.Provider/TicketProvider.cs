using Microsoft.EntityFrameworkCore;
using PTT.Database;
using PTT.DataContext;
using System;
using System.Collections.Generic;
using System.Threading.Tasks;

namespace PTT.Provider
{
    public class TicketProvider
    {
        private readonly PTTContext _context;

        public TicketProvider(PTTContext context)
        {
            _context = context;
        }

        public async Task<List<string>> GetAllApplicationNamesAsync()
        {
            return await _context.Applications.Select(a => a.Name).OrderBy(a => a).ToListAsync();
        }

        public async Task<List<Ticket>> GetTicketsByRoleAsync(string username, string role)
        {
            var query = _context.Tickets.AsQueryable();

            if (role == "User")
            {
                query = query.Where(t => t.CreatedBy == username);
            }
            else if (role == "Developer")
            {
                query = query.Where(t => t.AssignedDeveloper == username);
            }

            return await query.OrderByDescending(t => t.CreatedAt).ToListAsync();
        }

        public async Task<List<KeyValuePair<string, string>>> GetDeveloperLookupAsync()
        {
            return await _context.Users
                .Where(u => u.Role == "Developer")
                .OrderBy(u => u.FullName)
                .Select(u => new KeyValuePair<string, string>(u.Username, u.FullName))
                .ToListAsync();
        }

        public async Task<Ticket?> GetTicketDetailsWithAuthAsync(int id, string username, string role)
        {
            var ticket = await _context.Tickets
                .Include(t => t.ActivityLogs.OrderByDescending(l => l.CreatedAt))
                .FirstOrDefaultAsync(t => t.Id == id);

            if (ticket == null) return null;

            if (role == "User" && ticket.CreatedBy != username)
            {
                return null;
            }

            return ticket;
        }

        public async Task CreateTicketAsync(Ticket ticket, string username)
        {
            ticket.CreatedAt = DateTime.UtcNow;
            ticket.Status = "Open";
            _context.Tickets.Add(ticket);
            await _context.SaveChangesAsync();

            _context.ActivityLogs.Add(new ActivityLog
            {
                TicketId = ticket.Id,
                Note = "The ticket was successfully created.",
                User = username
            });
            await _context.SaveChangesAsync();
        }

        public async Task UpdateWorkflowAsync(int id, string status, string? developer, string? rootCause, string? resolution, string username)
        {
            var ticket = await _context.Tickets.FindAsync(id);
            if (ticket == null) return;

            string logChange = $"Updated by {username}: ";
            bool isChanged = false;

            if (ticket.Status != status)
            {
                logChange += $"Status [{ticket.Status} -> {status}]. ";
                ticket.Status = status;
                isChanged = true;
            }

            string? normalizedDev = string.IsNullOrWhiteSpace(developer) ? null : developer;
            if (ticket.AssignedDeveloper != normalizedDev)
            {
                logChange += $"Developer [{ticket.AssignedDeveloper ?? "Unassigned"} -> {normalizedDev ?? "Unassigned"}]. ";
                ticket.AssignedDeveloper = normalizedDev;
                isChanged = true;
            }

            if (status == "Resolved")
            {
                ticket.RootCause = rootCause;
                ticket.Resolution = resolution;
                logChange += "Root cause & Resolution filled in.";
                isChanged = true;
            }

            if (isChanged)
            {
                ticket.UpdatedAt = DateTime.UtcNow;
                _context.ActivityLogs.Add(new ActivityLog { TicketId = id, Note = logChange, User = username });
                await _context.SaveChangesAsync();
            }
        }

        public async Task AddCommentAsync(int ticketId, string note, string username)
        {
            _context.ActivityLogs.Add(new ActivityLog { TicketId = ticketId, Note = $"Comments : {note}", User = username });
            await _context.SaveChangesAsync();
        }

        public async Task<List<string>> GetAllDevelopersAsync() =>
            await _context.Users.Where(u => u.Role == "Developer").Select(u => u.FullName).ToListAsync();
    }
}
