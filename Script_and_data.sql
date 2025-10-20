
create database BHD
GO

USE [BHD]
GO
/****** Object:  Table [dbo].[Accounts]    Script Date: 10/18/2025 6:24:35 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Accounts](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[AccountNumber] [varchar](50) NOT NULL,
	[ClientID] [int] NOT NULL,
	[Balance] [decimal](18, 2) NOT NULL,
	[CreatedAt] [datetime] NOT NULL,
 CONSTRAINT [PK_Account] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Clients]    Script Date: 10/18/2025 6:24:35 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Clients](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FullName] [varchar](50) NOT NULL,
	[CreatedAt] [datetime] NOT NULL,
 CONSTRAINT [PK_Clients] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Transactions]    Script Date: 10/18/2025 6:24:35 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Transactions](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[AccountId] [int] NOT NULL,
	[Date] [datetime] NOT NULL,
	[Description] [nvarchar](200) NULL,
	[Amount] [decimal](18, 2) NOT NULL,
	[TransactionType] [varchar](10) NOT NULL,
	[FromAccountNumber] [varchar](20) NOT NULL,
	[ToAccountNumber] [varchar](20) NOT NULL,
 CONSTRAINT [PK__Transact__3214EC07CBCBA9D0] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Accounts] ON 
GO
INSERT [dbo].[Accounts] ([id], [AccountNumber], [ClientID], [Balance], [CreatedAt]) VALUES (1, N'10001', 1, CAST(500.00 AS Decimal(18, 2)), CAST(N'2025-10-17T15:29:19.813' AS DateTime))
GO
INSERT [dbo].[Accounts] ([id], [AccountNumber], [ClientID], [Balance], [CreatedAt]) VALUES (2, N'10002', 2, CAST(500.00 AS Decimal(18, 2)), CAST(N'2025-10-16T00:00:00.000' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Accounts] OFF
GO
SET IDENTITY_INSERT [dbo].[Clients] ON 
GO
INSERT [dbo].[Clients] ([Id], [FullName], [CreatedAt]) VALUES (1, N'Juan Roa', CAST(N'2025-10-18T16:43:35.293' AS DateTime))
GO
INSERT [dbo].[Clients] ([Id], [FullName], [CreatedAt]) VALUES (2, N'Maria Montaz', CAST(N'2025-10-18T16:43:55.313' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Clients] OFF
GO
SET IDENTITY_INSERT [dbo].[Transactions] ON 
GO
INSERT [dbo].[Transactions] ([Id], [AccountId], [Date], [Description], [Amount], [TransactionType], [FromAccountNumber], [ToAccountNumber]) VALUES (15, 1, CAST(N'2025-10-18T17:58:40.733' AS DateTime), N'Transferencia a 10002', CAST(100.00 AS Decimal(18, 2)), N'DEBIT', N'10001', N'10002')
GO
INSERT [dbo].[Transactions] ([Id], [AccountId], [Date], [Description], [Amount], [TransactionType], [FromAccountNumber], [ToAccountNumber]) VALUES (16, 2, CAST(N'2025-10-18T17:58:40.733' AS DateTime), N'Transferencia desde 10001', CAST(100.00 AS Decimal(18, 2)), N'CREDIT', N'10001', N'10002')
GO
INSERT [dbo].[Transactions] ([Id], [AccountId], [Date], [Description], [Amount], [TransactionType], [FromAccountNumber], [ToAccountNumber]) VALUES (17, 1, CAST(N'2025-10-18T17:58:47.887' AS DateTime), N'Transferencia a 10002', CAST(200.00 AS Decimal(18, 2)), N'DEBIT', N'10001', N'10002')
GO
INSERT [dbo].[Transactions] ([Id], [AccountId], [Date], [Description], [Amount], [TransactionType], [FromAccountNumber], [ToAccountNumber]) VALUES (18, 2, CAST(N'2025-10-18T17:58:47.887' AS DateTime), N'Transferencia desde 10001', CAST(200.00 AS Decimal(18, 2)), N'CREDIT', N'10001', N'10002')
GO
INSERT [dbo].[Transactions] ([Id], [AccountId], [Date], [Description], [Amount], [TransactionType], [FromAccountNumber], [ToAccountNumber]) VALUES (19, 1, CAST(N'2025-10-18T17:58:53.173' AS DateTime), N'Transferencia a 10002', CAST(300.00 AS Decimal(18, 2)), N'DEBIT', N'10001', N'10002')
GO
INSERT [dbo].[Transactions] ([Id], [AccountId], [Date], [Description], [Amount], [TransactionType], [FromAccountNumber], [ToAccountNumber]) VALUES (20, 2, CAST(N'2025-10-18T17:58:53.173' AS DateTime), N'Transferencia desde 10001', CAST(300.00 AS Decimal(18, 2)), N'CREDIT', N'10001', N'10002')
GO
INSERT [dbo].[Transactions] ([Id], [AccountId], [Date], [Description], [Amount], [TransactionType], [FromAccountNumber], [ToAccountNumber]) VALUES (21, 2, CAST(N'2025-10-18T18:10:55.173' AS DateTime), N'Transferencia a 10001', CAST(100.00 AS Decimal(18, 2)), N'DEBIT', N'10002', N'10001')
GO
INSERT [dbo].[Transactions] ([Id], [AccountId], [Date], [Description], [Amount], [TransactionType], [FromAccountNumber], [ToAccountNumber]) VALUES (22, 1, CAST(N'2025-10-18T18:10:55.227' AS DateTime), N'Transferencia desde 10002', CAST(100.00 AS Decimal(18, 2)), N'CREDIT', N'10002', N'10001')
GO
SET IDENTITY_INSERT [dbo].[Transactions] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Accounts_AccountNumber]    Script Date: 10/18/2025 6:24:35 PM ******/
ALTER TABLE [dbo].[Accounts] ADD  CONSTRAINT [UQ_Accounts_AccountNumber] UNIQUE NONCLUSTERED 
(
	[AccountNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Accounts] ADD  CONSTRAINT [DF_Accounts_CreatedAt]  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Clients] ADD  CONSTRAINT [DF_Clients_CreatedAt]  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Transactions] ADD  CONSTRAINT [DF__Transactio__Date__48CFD27E]  DEFAULT (getdate()) FOR [Date]
GO
ALTER TABLE [dbo].[Accounts]  WITH CHECK ADD  CONSTRAINT [FK_Accounts_Clients] FOREIGN KEY([ClientID])
REFERENCES [dbo].[Clients] ([Id])
GO
ALTER TABLE [dbo].[Accounts] CHECK CONSTRAINT [FK_Accounts_Clients]
GO
ALTER TABLE [dbo].[Transactions]  WITH CHECK ADD  CONSTRAINT [FK__Transacti__Accou__4AB81AF0] FOREIGN KEY([AccountId])
REFERENCES [dbo].[Accounts] ([id])
GO
ALTER TABLE [dbo].[Transactions] CHECK CONSTRAINT [FK__Transacti__Accou__4AB81AF0]
GO
ALTER TABLE [dbo].[Transactions]  WITH CHECK ADD  CONSTRAINT [CK__Transacti__Trans__49C3F6B7] CHECK  (([TransactionType]='DEBIT' OR [TransactionType]='CREDIT'))
GO
ALTER TABLE [dbo].[Transactions] CHECK CONSTRAINT [CK__Transacti__Trans__49C3F6B7]
GO
