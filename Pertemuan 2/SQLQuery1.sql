CREATE DATABASE TokoRetailDB;

USE TokoRetailDB;

CREATE TABLE KategoriProduk (
	KategoriID INT IDENTITY(1, 1) PRIMARY KEY,
	NamaKategori VARCHAR (100) NOT NULL UNIQUE
);

CREATE TABLE Produk (
	ProdukID INT IDENTITY(1001, 1) PRIMARY KEY,
	SKU VARCHAR(20) NOT NULL UNIQUE,
	NamaProduk VARCHAR(150) NOT NULL,
	Harga DECIMAL(10, 2) NOT NULL,
	Stok INT NOT NULL,
	KategoriID INT NULL,

	CONSTRAINT CHK_HargaPositif CHECK ( Harga >= 0),
	CONSTRAINT CHK_StokPositif CHECK ( Stok >= 0),
	CONSTRAINT FK_Produk_Kategori
		FOREIGN KEY (KategoriID)
		REFERENCES KategoriProduk(KategoriID)
);

INSERT INTO KategoriProduk (NamaKategori)
VALUES
('Elektronik');

INSERT INTO KategoriProduk (NamaKategori)
VALUES
('Pakaian'),
('Buku');

SELECT *
FROM KategoriProduk;

INSERT INTO Produk (SKU, NamaProduk, Harga, Stok, KategoriID)
VALUES
('ELEC-001', 'Laptop_gaming', 15000000.00, 50, 1);

INSERT INTO Produk (SKU, NamaProduk, Harga, Stok, KategoriID)
VALUES
('ELEC-002', 'Hp_gaming', 50000000.00, 50, 1);

SELECT *
FROM Produk;

UPDATE Produk
SET Stok = 30
WHERE ProdukID = 1005;

BEGIN TRANSACTION;

DELETE FROM Produk
WHERE ProdukID = 1006;

COMMIT TRANSACTION;

INSERT INTO Produk (SKU, NamaProduk, Harga, Stok, KategoriID)
VALUES
('BAJU-001', 'Kaos Putih', 50000000.00, 50, 6);

INSERT INTO Produk (SKU, NamaProduk, Harga, Stok, KategoriID)
VALUES
('BAJU-002', 'Kaos Hitam', 50000.00, 50, 6);

SELECT * FROM Produk;

BEGIN TRAN;

DELETE FROM Produk
WHERE ProdukID = 1009;

ROLLBACK TRANSACTION;

COMMIT TRANSACTION;
