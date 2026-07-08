USE [master]
GO
/****** Object:  Database [ProductionTicketTracker]    Script Date: 06/07/2026 16.36.01 ******/
CREATE DATABASE [ProductionTicketTracker]
 GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [ProductionTicketTracker].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [ProductionTicketTracker] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET ARITHABORT OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [ProductionTicketTracker] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [ProductionTicketTracker] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET  DISABLE_BROKER 
GO
ALTER DATABASE [ProductionTicketTracker] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [ProductionTicketTracker] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET RECOVERY FULL 
GO
ALTER DATABASE [ProductionTicketTracker] SET  MULTI_USER 
GO
ALTER DATABASE [ProductionTicketTracker] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [ProductionTicketTracker] SET DB_CHAINING OFF 
GO
ALTER DATABASE [ProductionTicketTracker] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [ProductionTicketTracker] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
EXEC sys.sp_db_vardecimal_storage_format N'ProductionTicketTracker', N'ON'
GO
USE [ProductionTicketTracker]
GO
/****** Object:  Table [dbo].[__EFMigrationsHistory]    Script Date: 06/07/2026 16.36.01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[__EFMigrationsHistory](
	[MigrationId] [nvarchar](150) NOT NULL,
	[ProductVersion] [nvarchar](32) NOT NULL,
 CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY CLUSTERED 
(
	[MigrationId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ActivityLogs]    Script Date: 06/07/2026 16.36.01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ActivityLogs](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[TicketId] [int] NOT NULL,
	[Note] [nvarchar](max) NOT NULL,
	[User] [nvarchar](100) NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
 CONSTRAINT [PK_ActivityLogs] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Applications]    Script Date: 06/07/2026 16.36.01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Applications](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK_Applications] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tickets]    Script Date: 06/07/2026 16.36.01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tickets](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Title] [nvarchar](150) NOT NULL,
	[Description] [nvarchar](max) NOT NULL,
	[Status] [nvarchar](20) NOT NULL,
	[AssignedDeveloper] [nvarchar](100) NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
	[UpdatedAt] [datetime2](7) NULL,
	[RootCause] [nvarchar](max) NULL,
	[Resolution] [nvarchar](max) NULL,
	[CreatedBy] [nvarchar](50) NOT NULL,
	[ApplicationName] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK_Tickets] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 06/07/2026 16.36.01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Username] [nvarchar](50) NOT NULL,
	[PasswordHash] [nvarchar](max) NOT NULL,
	[Role] [nvarchar](20) NOT NULL,
	[FullName] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK_Users] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
INSERT [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20260703075235_InitialTrackerMigration', N'8.0.0')
GO
INSERT [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20260703080118_AddCreatedByToTicket', N'8.0.0')
GO
INSERT [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20260706044503_AddApplicationNameToTicket', N'8.0.0')
GO
INSERT [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20260706063724_AddApplicationNameToTicketv2', N'8.0.0')
GO
SET IDENTITY_INSERT [dbo].[ActivityLogs] ON 
GO
INSERT [dbo].[ActivityLogs] ([Id], [TicketId], [Note], [User], [CreatedAt]) VALUES (1, 1, N'Ticket berhasil dibuat.', N'user1', CAST(N'2026-07-06T06:27:54.3435484' AS DateTime2))
GO
INSERT [dbo].[ActivityLogs] ([Id], [TicketId], [Note], [User], [CreatedAt]) VALUES (2, 1, N'Komentar: tolong cek issue ini segera', N'admin', CAST(N'2026-07-06T06:29:09.2612361' AS DateTime2))
GO
INSERT [dbo].[ActivityLogs] ([Id], [TicketId], [Note], [User], [CreatedAt]) VALUES (3, 1, N'Update oleh admin: ', N'admin', CAST(N'2026-07-06T06:29:11.4351245' AS DateTime2))
GO
INSERT [dbo].[ActivityLogs] ([Id], [TicketId], [Note], [User], [CreatedAt]) VALUES (4, 1, N'Update oleh admin: Developer [Unassigned -> dev1]. ', N'admin', CAST(N'2026-07-06T06:54:19.3042295' AS DateTime2))
GO
INSERT [dbo].[ActivityLogs] ([Id], [TicketId], [Note], [User], [CreatedAt]) VALUES (5, 1, N'Komentar: On Check ya', N'dev1', CAST(N'2026-07-06T06:55:51.3036707' AS DateTime2))
GO
INSERT [dbo].[ActivityLogs] ([Id], [TicketId], [Note], [User], [CreatedAt]) VALUES (6, 1, N'Update oleh dev1: Status [Open -> InProgress]. ', N'dev1', CAST(N'2026-07-06T06:56:01.8897153' AS DateTime2))
GO
INSERT [dbo].[ActivityLogs] ([Id], [TicketId], [Note], [User], [CreatedAt]) VALUES (7, 1, N'Update oleh dev1: Status [InProgress -> Resolved]. Root cause & Resolution diisi.', N'dev1', CAST(N'2026-07-06T07:05:22.5614169' AS DateTime2))
GO
INSERT [dbo].[ActivityLogs] ([Id], [TicketId], [Note], [User], [CreatedAt]) VALUES (8, 1, N'Komentar: Done ya', N'dev1', CAST(N'2026-07-06T07:05:36.4237056' AS DateTime2))
GO
INSERT [dbo].[ActivityLogs] ([Id], [TicketId], [Note], [User], [CreatedAt]) VALUES (9, 1, N'Komentar: Oke, akun crm123 sudah bisa dicoba login kembali, terima kasih --tim support', N'admin', CAST(N'2026-07-06T07:06:36.3400233' AS DateTime2))
GO
INSERT [dbo].[ActivityLogs] ([Id], [TicketId], [Note], [User], [CreatedAt]) VALUES (10, 1, N'Update oleh admin: Root cause & Resolution diisi.', N'admin', CAST(N'2026-07-06T07:06:39.2807442' AS DateTime2))
GO
INSERT [dbo].[ActivityLogs] ([Id], [TicketId], [Note], [User], [CreatedAt]) VALUES (11, 1, N'Update oleh admin: Status [Resolved -> Closed]. ', N'admin', CAST(N'2026-07-06T07:06:43.1470268' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[ActivityLogs] OFF
GO
SET IDENTITY_INSERT [dbo].[Applications] ON 
GO
INSERT [dbo].[Applications] ([Id], [Name]) VALUES (1, N'CRM Portal')
GO
INSERT [dbo].[Applications] ([Id], [Name]) VALUES (2, N'HRIS & Payroll')
GO
INSERT [dbo].[Applications] ([Id], [Name]) VALUES (3, N'Finance & Accounting')
GO
INSERT [dbo].[Applications] ([Id], [Name]) VALUES (4, N'E-Procurement')
GO
INSERT [dbo].[Applications] ([Id], [Name]) VALUES (5, N'Supply Chain System')
GO
SET IDENTITY_INSERT [dbo].[Applications] OFF
GO
SET IDENTITY_INSERT [dbo].[Tickets] ON 
GO
INSERT [dbo].[Tickets] ([Id], [Title], [Description], [Status], [AssignedDeveloper], [CreatedAt], [UpdatedAt], [RootCause], [Resolution], [CreatedBy], [ApplicationName]) VALUES (1, N'Issue saat login CRM Portal', N'saat akan login tidak bisa menggunakan akun crm123', N'Closed', N'dev1', CAST(N'2026-07-06T06:27:54.1928617' AS DateTime2), CAST(N'2026-07-06T07:06:43.1470258' AS DateTime2), N'Bug yang terjadi karena impact dari modul error', N'hotfix deployment senin 06 Juli 2026', N'user1', N'CRM Portal')
GO
SET IDENTITY_INSERT [dbo].[Tickets] OFF
GO
SET IDENTITY_INSERT [dbo].[Users] ON 
GO
INSERT [dbo].[Users] ([Id], [Username], [PasswordHash], [Role], [FullName]) VALUES (1, N'admin', N'admin123', N'Admin', N'System Administrator')
GO
INSERT [dbo].[Users] ([Id], [Username], [PasswordHash], [Role], [FullName]) VALUES (2, N'dev1', N'dev123', N'Developer', N'John Doe (Dev)')
GO
INSERT [dbo].[Users] ([Id], [Username], [PasswordHash], [Role], [FullName]) VALUES (3, N'user1', N'user123', N'User', N'Anisa Lestari (Staff Non-IT)')
GO
INSERT [dbo].[Users] ([Id], [Username], [PasswordHash], [Role], [FullName]) VALUES (4, N'dev2', N'dev123', N'Developer', N'Rian Hidayat (Senior Dev)')
GO
INSERT [dbo].[Users] ([Id], [Username], [PasswordHash], [Role], [FullName]) VALUES (5, N'dev3', N'dev123', N'Developer', N'Siti Aminah (Fullstack Dev)')
GO
INSERT [dbo].[Users] ([Id], [Username], [PasswordHash], [Role], [FullName]) VALUES (6, N'dev4', N'dev123', N'Developer', N'Kevin Wijaya (Frontend Dev)')
GO
INSERT [dbo].[Users] ([Id], [Username], [PasswordHash], [Role], [FullName]) VALUES (7, N'user2', N'user123', N'User', N'Budi Santoso (Divisi Finance)')
GO
INSERT [dbo].[Users] ([Id], [Username], [PasswordHash], [Role], [FullName]) VALUES (8, N'user3', N'user123', N'User', N'Citra Lestari (Divisi Marketing)')
GO
INSERT [dbo].[Users] ([Id], [Username], [PasswordHash], [Role], [FullName]) VALUES (9, N'user4', N'user123', N'User', N'Dewi Saputri (Divisi Operational)')
GO
SET IDENTITY_INSERT [dbo].[Users] OFF
GO
/****** Object:  Index [IX_ActivityLogs_TicketId]    Script Date: 06/07/2026 16.36.01 ******/
CREATE NONCLUSTERED INDEX [IX_ActivityLogs_TicketId] ON [dbo].[ActivityLogs]
(
	[TicketId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Tickets] ADD  DEFAULT (N'') FOR [CreatedBy]
GO
ALTER TABLE [dbo].[Tickets] ADD  DEFAULT (N'') FOR [ApplicationName]
GO
ALTER TABLE [dbo].[ActivityLogs]  WITH CHECK ADD  CONSTRAINT [FK_ActivityLogs_Tickets_TicketId] FOREIGN KEY([TicketId])
REFERENCES [dbo].[Tickets] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[ActivityLogs] CHECK CONSTRAINT [FK_ActivityLogs_Tickets_TicketId]
GO
USE [master]
GO
ALTER DATABASE [ProductionTicketTracker] SET  READ_WRITE 
GO
