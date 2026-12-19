USE TokoRetailDB;
GO

ALTER TABLE Produk
ALTER COLUMN ProdukID INT NOT NULL;
GO

IF NOT EXISTS (
    SELECT 1
    FROM sys.key_constraints
    WHERE name = 'PK_Produk'
      AND parent_object_id = OBJECT_ID('dbo.Produk')
)
BEGIN
    ALTER TABLE Produk
    ADD CONSTRAINT PK_Produk PRIMARY KEY (ProdukID);
END;
GO

IF COL_LENGTH('dbo.Pelanggan', 'NoTelepon') IS NULL
BEGIN
    ALTER TABLE Pelanggan
    ADD NoTelepon VARCHAR(20) NULL;
END;
GO

ALTER TABLE Produk
ALTER COLUMN Harga DECIMAL(10, 2) NOT NULL;
GO

EXEC sp_help 'Produk';
EXEC sp_help 'Pelanggan';
GO