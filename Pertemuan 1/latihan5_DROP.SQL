
USE TokoRetailDB;
GO

-- 1. Membuat tabel detail
CREATE TABLE PesananDetail (
    PesananDetailID INT IDENTITY(1,1) PRIMARY KEY,
    PesananID INT NOT NULL,
    ProdukID INT NOT NULL,
    Jumlah INT NOT NULL,

    CONSTRAINT FK_Detail_Header
        FOREIGN KEY (PesananID)
        REFERENCES PesananHeader(PesananID),

    CONSTRAINT FK_Detail_Produk
        FOREIGN KEY (ProdukID)
        REFERENCES Produk(ProdukID)
);
GO

-- 2. Percobaan menghapus Pelanggan (diharapkan gagal)
PRINT 'Mencoba menghapus Pelanggan... (Harusnya Gagal)';
DROP TABLE Pelanggan;
GO

-- 3. Percobaan menghapus PesananHeader (diharapkan gagal)
PRINT 'Mencoba menghapus PesananHeader... (Harusnya Gagal)';
DROP TABLE PesananHeader;
GO

-- 4. Menghapus tabel dengan urutan yang benar
DROP TABLE PesananDetail;
GO

DROP TABLE PesananHeader;
GO

DROP TABLE Pelanggan;
GO

PRINT 'Semua tabel pesanan dan pelanggan berhasil dihapus.';
GO
