-- create database
CREATE DATABASE TokoRetailDB;

-- use the database
USE TokoRetailDB;

-- create the table kategori
CREATE TABLE KategoriProduk (
    KategoriID INT IDENTITY(1,1) PRIMARY KEY, -- (angka mulai, auto increment)
    NamaKategori VARCHAR(100) NOT NULL UNIQUE  --NOT NULL (wajib diisi), UNIQUE (agar tidak ada data yang sama)
);

-- create table product
CREATE TABLE Produk (
    ProdukID INT IDENTITY(1001,1) PRIMARY KEY,
    SKU VARCHAR(20) NOT NULL UNIQUE,
    NamaProduk VARCHAR(150) NOT NULL,
    Harga DECIMAL(10,2),  -- (total digit, total angka dibelakang koma)
    Stok INT NOT NULL,
    KategoriID INT NULL,

    -- harganya !negatif
    CONSTRAINT CHK_HargaPositif CHECK (Harga >= 0),
    -- stok !negatif
    CONSTRAINT CHK_StokPositif CHECK (Stok >= 0),
    -- relasikan dengan tabel kategoriproduk
    CONSTRAINT FK_Produk_Kategori
       FOREIGN KEY (KategoriID)
       REFERENCES KategoriProduk(KategoriID)
);

-- memasukan data ke tabel kategoriproduk
INSERT INTO KategoriProduk (NamaKategori)
VALUES
('Elektronik');

INSERT INTO KategoriProduk (NamaKategori)
VALUES
('Pakaian'),
('Buku');

-- check all the table from
SELECT * 
FROM KategoriProduk;
-- check
SELECT NamaKategori 
FROM KategoriProduk;

-- add data to table produk
INSERT INTO Produk (SKU, NamaProduk, Harga, Stok, KategoriID)
VALUES 
('ELEC-001', 'Laptop gaming', 15000000.00, 50, 2);

INSERT INTO Produk (SKU, NamaProduk, Harga, Stok, KategoriID)
VALUES 
('ELEC-002', 'HP gaming', 50000000.00, 50, 1);

-- check the table
SELECT * 
FROM Produk;

-- mengubah/update data (stok laptop)
UPDATE Produk
SET Stok = 30
WHERE ProdukID = 1001;

-- delete data hp
BEGIN TRANSACTION;

DELETE FROM Produk
WHERE ProdukID = 1002;

-- 
COMMIT TRANSACTION;

--add another
INSERT INTO Produk (SKU, NamaProduk, Harga, Stok, KategoriID)
VALUES 
('BAJU-001', 'Kaos Putih', 50000.00, 30, 2);
INSERT INTO Produk (SKU, NamaProduk, Harga, Stok, KategoriID)
VALUES 
('BAJU-002', 'Kaos Hitam', 50000.00, 30, 2);

-- delete kaos putih
BEGIN TRANSACTION;

DELETE FROM Produk
WHERE ProdukID = 1003;

-- kembalikan data kaos putih
ROLLBACK TRANSACTION;
