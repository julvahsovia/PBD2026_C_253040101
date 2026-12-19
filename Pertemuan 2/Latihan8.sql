/* 1. Buat 1 pesanan untuk Budi */
INSERT INTO PesananHeader (PelangganID, StatusPesanan)
VALUES (1, 'Baru');
PRINT 'Data Pesanan Budi:';
SELECT * FROM PesananHeader WHERE PelangganID = 1;
GO
/* 2. Coba hapus Pelanggan Budi (PelangganID 1) */
PRINT 'Mencoba menghapus Budi...';
BEGIN TRANSACTION;
DELETE FROM Pelanggan
WHERE PelangganID = 1;
-- Perintah ini akan GAGAL!
ROLLBACK TRANSACTION; -- Batalkan (walaupun sudah gagal)