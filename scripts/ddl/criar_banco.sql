USE [master];
GO

IF DB_ID(N'EstoqueEcommerce') IS NULL
BEGIN
    CREATE DATABASE [EstoqueEcommerce];
END;
GO
