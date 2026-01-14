USE [loan_portfolio]
GO

/****** Object:  Table [dbo].[customers]    Script Date: 1/14/2026 7:41:16 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[customers](
	[Customer_id] [int] NOT NULL,
	[emp_length] [nvarchar](50) NULL,
	[home_ownership] [nvarchar](50) NULL,
	[addr_state] [nvarchar](50) NULL,
 CONSTRAINT [PK_customers_1] PRIMARY KEY CLUSTERED 
(
	[Customer_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO


USE [loan_portfolio]
GO

/****** Object:  Table [dbo].[Loans]    Script Date: 1/14/2026 7:42:48 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Loans](
	[Loan_id] [int] NOT NULL,
	[Customer_id] [int] NOT NULL,
	[grade] [nvarchar](50) NOT NULL,
	[sub_grade] [nvarchar](50) NOT NULL,
	[loan_amount] [int] NOT NULL,
	[funded_amount] [int] NOT NULL,
	[issue_date] [date] NOT NULL,
	[loan_purpose] [nvarchar](50) NOT NULL,
	[int_rate] [float] NOT NULL,
 CONSTRAINT [PK_Loans_1] PRIMARY KEY CLUSTERED 
(
	[Loan_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Loans]  WITH CHECK ADD  CONSTRAINT [fk_customer] FOREIGN KEY([Customer_id])
REFERENCES [dbo].[customers] ([Customer_id])
GO




USE [loan_portfolio]
GO

/****** Object:  Table [dbo].[Payments]    Script Date: 1/14/2026 7:43:20 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Payments](
	[payment_id] [smallint] NOT NULL,
	[loan_id] [int] NOT NULL,
	[customer_id] [int] NOT NULL,
	[last_payment_date] [date] NULL,
	[total_payment] [float] NOT NULL,
	[revolving_balance] [int] NOT NULL,
 CONSTRAINT [PK_Payments_1] PRIMARY KEY CLUSTERED 
(
	[payment_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Payments]  WITH CHECK ADD  CONSTRAINT [fk_payments_loans_1] FOREIGN KEY([loan_id])
REFERENCES [dbo].[Loans] ([Loan_id])
GO




USE [loan_portfolio]
GO

/****** Object:  Table [dbo].[Risk_analysis]    Script Date: 1/14/2026 7:43:33 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Risk_analysis](
	[loan_id] [int] NOT NULL,
	[customer_id] [int] NOT NULL,
	[grade_bucket] [nvarchar](50) NOT NULL,
	[subgrade_bucket] [nvarchar](50) NOT NULL,
	[revolving_buckets] [nvarchar](50) NOT NULL,
	[risk_flags] [nvarchar](50) NULL
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Risk_analysis]  WITH CHECK ADD  CONSTRAINT [fk_ln] FOREIGN KEY([loan_id])
REFERENCES [dbo].[Loans] ([Loan_id])
GO




