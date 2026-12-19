
USE TokoRetailDB;
GO

/* 1. Buat tabel arsip jika belum tersedia */
IF OBJECT_ID('dbo.ProdukArsip', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.ProdukArsip (
        ProdukID INT PRIMARY KEY,
        SKU VARCHAR(20) NOT NULL,
        NamaProduk VARCHAR(150) NOT NULL,
        Harga DECIMAL(10, 2) NOT NULL,
        TanggalArsip DATE DEFAULT GETDATE()
    );
END;
GO

/* 2. Mulai transaksi */
BEGIN TRANSACTION;

BEGIN TRY

    /* 3. Habiskan stok Kaos */
    UPDATE dbo.Produk
    SET Stok = 0
    WHERE SKU = 'PAK-001';

    /* 4. Salin data ke tabel arsip */
    INSERT INTO dbo.ProdukArsip
        (ProdukID, SKU, NamaProduk, Harga)
    SELECT ProdukID, SKU, NamaProduk, Harga
    FROM dbo.Produk
    WHERE Stok = 0
    AND NOT EXISTS (
        SELECT 1
        FROM dbo.ProdukArsip A
        WHERE A.ProdukID = dbo.Produk.ProdukID
    );

    /* 5. Hapus data yang sudah diarsip */
    DELETE FROM dbo.Produk
    WHERE Stok = 0
    AND EXISTS (
        SELECT 1
        FROM dbo.ProdukArsip A
        WHERE A.ProdukID = dbo.Produk.ProdukID
    );

    /* 6. Verifikasi */
    PRINT 'Cek Produk Aktif:';
    SELECT * FROM dbo.Produk;

    PRINT 'Cek Produk Arsip:';
    SELECT * FROM dbo.ProdukArsip;

    COMMIT TRANSACTION;
    PRINT 'Transaksi berhasil!';

END TRY
BEGIN CATCH
    ROLLBACK TRANSACTION;
    PRINT ERROR_MESSAGE();
END CATCH;
