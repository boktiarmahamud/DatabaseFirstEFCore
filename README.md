ASP.NET Core 10.0 – Database First with Entity Framework Core

This project demonstrates the Database-First approach using Entity Framework Core in an ASP.NET Core 10.0 application. The database schema is used as the source of truth, and Entity Framework Core is used to generate entity models and a DbContext from an existing SQL Server database.

Project Overview

In this application, Entity Framework Core reverse engineering (scaffolding) is used to create models from an existing database. This approach is commonly used when working with legacy databases, predefined schemas, or systems where the database is managed independently from the application code.

Technologies

ASP.NET Core 10.0

Entity Framework Core

Microsoft SQL Server / SQL Server Express

Microsoft.EntityFrameworkCore.SqlServer

Database First Approach

The Database-First approach allows developers to:

Work with an existing database

Automatically generate entity classes

Keep the database schema as the primary design reference

Scaffolding Command

The database models were generated using the following EF Core command:

Scaffold-DbContext "Server=YOUR_SERVER;Database=YOUR_DATABASE;Trusted_Connection=True;TrustServerCertificate=True;" Microsoft.EntityFrameworkCore.SqlServer -OutputDir Models


Note: TrustServerCertificate=True is commonly required for local SQL Server instances due to self-signed certificates.

Configuration

Store the database connection string in appsettings.json:

{
  "ConnectionStrings": {
    "DefaultConnection": "Server=...;Database=...;Trusted_Connection=True;TrustServerCertificate=True;"
  }
}

Project Structure

Models/ – Entity classes generated from the database

DbContext – Represents the database and manages data access

Controllers / Services – Application logic using EF Core

When to Use Database First

Existing or legacy database

Database schema controlled by DBAs

Rapid development over a stable data model

Important Notes

Re-running scaffolding may overwrite generated files

Ensure all EF Core packages use matching versions

Migrations should be used carefully in Database-First projects
