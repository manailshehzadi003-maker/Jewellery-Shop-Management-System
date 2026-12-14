# Jewellery Shop Management System

A desktop-based Jewellery Shop Management System developed in **C# Windows Forms** using **SQL Server** as the database. The application provides a graphical interface for managing shop users, customers, jewellery inventory, sales, billing, and low-stock reports.

## Technologies Used

- C#
- Windows Forms
- .NET / Visual Studio
- Microsoft SQL Server
- T-SQL

## Main Modules

- **Login (`Form1`):** User sign-in interface with credential authentication.
- **Main Dashboard (`DashboardForm`):** Central navigation hub to access customers, jewellery items, sales billing, logout, and a real-time **Low Stock Report** view.
- **Customer Management (`CustomerForm`):** Add, update, delete, search, and view customer registration records (name, phone, email, address).
- **Jewellery Inventory Management (`JewelleryForm`):** Maintain jewellery item details including item name, category, material, weight, price, and stock quantity, along with search functionality.
- **Sales & Billing Management (`SalesForm`):** Create sales records, add line-item sale details, search sales transactions, and manage billing records.
- **Database Operations:** Store and manage users, customers, jewellery items, sales, and sale details with automated stock deduction and reporting.

## Database

The SQL script is provided as `DB_Project.sql`.

It creates the `JewelleryShopDB` database and defines five tables:

1. `USERS`
2. `CUSTOMER`
3. `JEWELLERY_ITEM`
4. `SALE`
5. `SALE_DETAIL`

The script also includes:

- Primary keys, foreign keys, unique, `NOT NULL`, and `CHECK` constraints
- Sample records (20 records per table)
- 2 views (`vw_SalesSummary`, `vw_LowStockItems`)
- 2 triggers (`trg_AfterSaleDetailInsert`, `trg_PreventNegativeStock`)
- 2 scalar user-defined functions (`fn_SaleTotalWeight`, `fn_CustomerTotalSpent`)
- 2 stored procedures (`sp_GetCustomerSales`, `sp_GetItemsByMaterial`)
- Analytical queries and SQL statements for testing database objects

## Project Structure

The repository contains the zipped C# Windows Forms project, database script, and documentation files:

```text
Jewellery-Shop-Management-System/
├── 24-ARID-0104_JewelleryShopManagementSystem_GUI.zip
│   └── 24-ARID-0104_JewelleryShopManagementSystem_GUI/
│       ├── Properties/
│       ├── 24-ARID-0076_JewelleryShopManagementSystem_GUI.csproj
│       ├── 24-ARID-0076_JewelleryShopManagementSystem_GUI.sln
│       ├── App.config
│       ├── CustomerForm.cs
│       ├── CustomerForm.Designer.cs
│       ├── DashboardForm.cs
│       ├── DashboardForm.Designer.cs
│       ├── Form1.cs
│       ├── Form1.Designer.cs
│       ├── Form1.resx
│       ├── JewelleryForm.cs
│       ├── JewelleryForm.Designer.cs
│       ├── Program.cs
│       ├── SalesForm.cs
│       └── SalesForm.Designer.cs
├── DB_Project.sql
├── TEAM # 07.rtf
└── TEAM7.pdf

24-ARID-0104_JewelleryShopManagementSystem_GUI.zip contains the Visual Studio solution and C# Windows Forms source code.

DB_Project.sql contains the SQL Server database schema, sample data, and programmable database objects.

TEAM # 07.rtf and TEAM7.pdf contain the project documentation and application GUI screenshots.

## How to Run
1. Install Visual Studio with the **.NET desktop development**
workload.
2. Install or configure Microsoft SQL Server and SQL Server Management
Studio (SSMS).

3. Extract 24-ARID-0104_JewelleryShopManagementSystem_GUI.zip and open the .sln solution file in Visual Studio.

4. Check the database connection string settings in App.config and/or the form code files, and update the SQL Server instance name and authentication settings to match your system.

5. Build the solution and run the application.

## GUI Documentation
The files TEAM # 07.rtf and TEAM7.pdf contain screenshots of the application interface, including the Login, Main Dashboard, Low Stock Report, Customer Registration & Management, Jewellery Inventory Management, and Sales & Billing Management forms.

## Important Security Note
The supplied SQL script contains demonstration user records and plain-text sample passwords (such as admin_fatima and staff_manail). These are for coursework/demo purposes only. Do not use real passwords or publish real credentials. For a production deployment, store passwords securely using a strong password-hashing algorithm and protect database connection credentials.

Author
Developed as an academic project.
