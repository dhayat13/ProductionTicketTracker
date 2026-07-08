========================================================================
                 PRODUCTION TICKET TRACKER (PTT)
========================================================================

Aplikasi Production Ticket Tracker (PTT) ini dibuat untuk memenuhi target
technical test. Aplikasi ini berfungsi untuk mengelola dan memantau laporan 
gangguan (issue) yang terjadi di lingkungan production.

------------------------------------------------------------------------
1. PEMENUHAN REQUIREMENT (CHECKLIST TEST)
------------------------------------------------------------------------
Semua poin tugas yang diberikan sudah selesai diimplementasikan 100%:
1. Membuat ticket production issue (Form input dinamis sesuai aplikasi).
2. Menampilkan daftar ticket (Otomatis terfilter aman sesuai dengan role).
3. Melihat detail ticket (Informasi lengkap kronologi gangguan).
4. Mengubah status ticket (Workflow: Open -> InProgress -> Resolved -> Closed).
5. Assign ticket ke developer (Fitur distribusi tiket oleh Admin/Helpdesk).
6. Menambahkan komentar/activity log (Pencatatan audit trail & diskusi).
7. Menyimpan root cause & resolution (Wajib diisi Dev saat set Resolved).
8. Menyediakan README cara menjalankan aplikasi (Dokumentasi ini).


------------------------------------------------------------------------
2. TEKNOLOGI YANG DIGUNAKAN
------------------------------------------------------------------------
* Backend: .NET 8.0 (ASP.NET Core MVC)
* Database / ORM: SQL Server & Entity Framework Core
* Frontend UI: Bootstrap 5 (Responsive Layout)
* Authentication: Custom Cookie Authentication & Claims Role


------------------------------------------------------------------------
3. CARA MENJALANKAN APLIKASI
------------------------------------------------------------------------
Harap ikuti 3 langkah mudah berikut untuk menjalankan aplikasi:

Langkah 1: Restore Database
Disini sudah disediakan backup database berupa file (.bak) dan script (.sql).
Untuk restore DB bisa memilih salah satu cara di bawah ini:
- Opsi A : Buka SQL Server Management Studio (SSMS), klik kanan pada bagian 'Databases' -> pilih 'Restore Database', lalu arahkan ke file .bak yang disertakan.
- Opsi B: Buat database baru bernama 'ProductionTicketTracker', lalu buka dan eksekusi (klik Execute / F5) file script .sql yang ada di dalam folder projek untuk 
	meng-generate tabel dan data awalnya.

Langkah 2: Sesuaikan Connection String
Buka file 'appsettings.json' yang ada di dalam projek 'PTT.Web', lalu ubah nama 'Server' sesuai dengan konfigurasi SQL Server lokal di komputer (menggunakan windows auth) :

"ConnectionStrings": {
  "DefaultConnection": "Server=NAMA_SERVER_SQL_LOKAL;Database=ProductionTicketTracker;Trusted_Connection=True;TrustServerCertificate=True;"
}

Langkah 3: Jalankan Projek
Buka solution (.sln) menggunakan Visual Studio 2022, lalu tekan tombol Start (Run) / F5.

Atau jika menggunakan terminal/CMD, masuk ke folder projek Utama dan ketik perintah berikut:
dotnet run --project PTT.Web/PTT.Web.csproj

Buka browser dan akses alamat URL yang muncul di terminal (misalnya: 
https://localhost:7235).


------------------------------------------------------------------------
4. AKUN DEMO UNTUK PENGUJIAN (DATA TESTING)
------------------------------------------------------------------------
Sistem ini memiliki fitur Isolasi Data berdasarkan Role. Silakan gunakan akun-akun di bawah ini untuk menguji perbedaan hak aksesnya:

ROLE: Admin / Helpdesk
- Username: admin
- Password: admin123
- Hak Akses: Bisa melihat semua tiket di sistem, membuat tiket baru, menugaskan developer (assign), dan mengubah status workflow tiket.

ROLE: Developer (IT Team)
- Username: dev1, dev2, dev3, dev4
- Password: dev123
- Hak Akses: Fokus mengerjakan tiket issue. Bisa menambah komentar atau catatan teknis, mengubah status menjadi InProgress atau Resolved 
  (Wajib mengisi form Root Cause & Resolution).

ROLE: User (Non-IT Pelapor)
- Username: user1, user2, user3, user4
- Password: user123
- Hak Akses: Bertindak sebagai pelapor bisnis. Bisa membuat tiket baru, melihat detail tiketnya sendiri, dan HANYA bisa melihat daftar tiket 
  miliknya saja (tidak bisa melihat tiket milik divisi/user lain).
