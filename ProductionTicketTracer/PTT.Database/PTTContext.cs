using Microsoft.EntityFrameworkCore;
using PTT.DataContext;

namespace PTT.Database
{
    public class PTTContext : DbContext
    {
        public PTTContext(DbContextOptions<PTTContext> options) : base(options)
        {
        }

        public DbSet<User> Users { get; set; }
        public DbSet<Ticket> Tickets { get; set; }
        public DbSet<ActivityLog> ActivityLogs { get; set; }
        public DbSet<Application> Applications { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            // Relasi Cascading untuk Logs
            modelBuilder.Entity<ActivityLog>()
                .HasOne(a => a.Ticket)
                .WithMany(t => t.ActivityLogs)
                .HasForeignKey(a => a.TicketId)
                .OnDelete(DeleteBehavior.Cascade);

            // Seed Data Awal Pengguna untuk Keperluan Login Test
            modelBuilder.Entity<User>().HasData(
                new User { Id = 1, Username = "admin", PasswordHash = "admin123", Role = "Admin", FullName = "System Administrator" },
                new User { Id = 2, Username = "dev1", PasswordHash = "dev123", Role = "Developer", FullName = "John Doe (Dev)" }
            );
            modelBuilder.Entity<Application>().HasData(
        new Application { Id = 1, Name = "CRM Portal" },
        new Application { Id = 2, Name = "HRIS & Payroll" },
        new Application { Id = 3, Name = "Finance & Accounting" },
        new Application { Id = 4, Name = "E-Procurement" },
        new Application { Id = 5, Name = "Supply Chain System" }
    );

        }
    }
}
