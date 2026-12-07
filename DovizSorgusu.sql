USE master;
GO

-- Varsa bağlantıları kes ve veritabanını zorla sil
IF DB_ID('DovizTakipDB') IS NOT NULL
BEGIN
    ALTER DATABASE DovizTakipDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DovizTakipDB;
END
GO

CREATE DATABASE DovizTakipDB;
GO

USE DovizTakipDB;
GO

-- 1) Dovizler
CREATE TABLE Dovizler (
    DovizID INT IDENTITY(1,1) PRIMARY KEY,
    DovizKodu VARCHAR(10),
    DovizAdi NVARCHAR(50),
    AlisFiyati DECIMAL(18,4),
    SatisFiyati DECIMAL(18,4),
    SonGuncelleme DATETIME DEFAULT GETDATE()
);
INSERT INTO Dovizler (DovizKodu, DovizAdi, AlisFiyati, SatisFiyati) VALUES
('USD', 'Amerikan Dolari', 42.50, 42.75),
('EUR', 'Euro', 49.20, 49.55),
('GBP', 'Ingiliz Sterlini', 56.80, 57.15);

-- 2) Ulkeler
CREATE TABLE Ulkeler (
    UlkeID INT IDENTITY(1,1) PRIMARY KEY,
    UlkeKodu VARCHAR(5),
    UlkeAdi NVARCHAR(50)
);
INSERT INTO Ulkeler (UlkeKodu, UlkeAdi) VALUES
('TR', 'Turkiye'),
('US', 'Amerika'),
('DE', 'Almanya');

-- 3) Bankalar
CREATE TABLE Bankalar (
    BankaID INT IDENTITY(1,1) PRIMARY KEY,
    BankaAdi NVARCHAR(50),
    UlkeKodu VARCHAR(5)
);
INSERT INTO Bankalar (BankaAdi, UlkeKodu) VALUES
('Merkez Bankasi', 'TR'),
('Ziraat Bankasi', 'TR'),
('Deutsche Bank', 'DE');

-- 4) Subeler
CREATE TABLE Subeler (
    SubeID INT IDENTITY(1,1) PRIMARY KEY,
    SubeAdi NVARCHAR(50),
    Sehir NVARCHAR(50)
);
INSERT INTO Subeler (SubeAdi, Sehir) VALUES
('Merkez Sube', 'Ankara'),
('Kizilay Sube', 'Ankara'),
('Frankfurt Sube', 'Frankfurt');

-- 5) Personeller
CREATE TABLE Personeller (
    PersonelID INT IDENTITY(1,1) PRIMARY KEY,
    PersonelAdi NVARCHAR(50),
    Gorev NVARCHAR(50)
);
INSERT INTO Personeller (PersonelAdi, Gorev) VALUES
('Ali Yilmaz', 'Gise Gorevlisi'),
('Ayse Demir', 'Musteri Temsilcisi'),
('Mehmet Kaya', 'Doviz Uzmani');

-- 6) Musteriler
CREATE TABLE Musteriler (
    MusteriID INT IDENTITY(1,1) PRIMARY KEY,
    MusteriAdi NVARCHAR(50),
    UlkeKodu VARCHAR(5)
);
INSERT INTO Musteriler (MusteriAdi, UlkeKodu) VALUES
('Ahmet Sahin', 'TR'),
('John Smith', 'US'),
('Hans Muller', 'DE');

-- 7) Hesaplar
CREATE TABLE Hesaplar (
    HesapID INT IDENTITY(1,1) PRIMARY KEY,
    HesapNo VARCHAR(20),
    DovizKodu VARCHAR(10),
    Bakiye DECIMAL(18,2)
);
INSERT INTO Hesaplar (HesapNo, DovizKodu, Bakiye) VALUES
('TR001', 'TRY', 100000.00),
('TR002', 'USD', 5000.00),
('DE003', 'EUR', 7500.00);

-- 8) IslemTurleri
CREATE TABLE IslemTurleri (
    IslemTurID INT IDENTITY(1,1) PRIMARY KEY,
    TurAdi NVARCHAR(50)
);
INSERT INTO IslemTurleri (TurAdi) VALUES
('Alis'),
('Satis'),
('Transfer');

-- 9) Islemler
CREATE TABLE Islemler (
    IslemID INT IDENTITY(1,1) PRIMARY KEY,
    HesapNo VARCHAR(20),
    TurAdi NVARCHAR(50),
    Tutar DECIMAL(18,2),
    IslemTarihi DATETIME DEFAULT GETDATE()
);
INSERT INTO Islemler (HesapNo, TurAdi, Tutar) VALUES
('TR001', 'Alis', 1000.00),
('TR002', 'Satis', 500.00),
('DE003', 'Transfer', 250.00);

-- 10) DovizCiftleri
CREATE TABLE DovizCiftleri (
    CiftID INT IDENTITY(1,1) PRIMARY KEY,
    CiftAdi VARCHAR(10),
    Aciklama NVARCHAR(50)
);
INSERT INTO DovizCiftleri (CiftAdi, Aciklama) VALUES
('USD/TRY', 'Dolar Turk Lirasi'),
('EUR/TRY', 'Euro Turk Lirasi'),
('EUR/USD', 'Euro Dolar');

-- 11) CiftKurlari
CREATE TABLE CiftKurlari (
    CiftKurID INT IDENTITY(1,1) PRIMARY KEY,
    CiftAdi VARCHAR(10),
    Kur DECIMAL(18,4),
    Tarih DATE
);
INSERT INTO CiftKurlari (CiftAdi, Kur, Tarih) VALUES
('USD/TRY', 42.50, '2024-01-01'),
('EUR/TRY', 49.20, '2024-01-01'),
('EUR/USD', 1.0880, '2024-01-01');

-- 12) Alarmlar
CREATE TABLE Alarmlar (
    AlarmID INT IDENTITY(1,1) PRIMARY KEY,
    MusteriAdi NVARCHAR(50),
    CiftAdi VARCHAR(10),
    HedefKur DECIMAL(18,4)
);
INSERT INTO Alarmlar (MusteriAdi, CiftAdi, HedefKur) VALUES
('Ahmet Sahin', 'USD/TRY', 43.00),
('John Smith', 'EUR/TRY', 49.00),
('Hans Muller', 'EUR/USD', 1.1000);

-- 13) DovizBurosu
CREATE TABLE DovizBurosu (
    BuroID INT IDENTITY(1,1) PRIMARY KEY,
    BuroAdi NVARCHAR(50),
    Sehir NVARCHAR(50)
);
INSERT INTO DovizBurosu (BuroAdi, Sehir) VALUES
('Merkez Buro', 'Ankara'),
('Kizilay Buro', 'Ankara'),
('Frankfurt Buro', 'Frankfurt');

-- 14) KurGecmisi
CREATE TABLE KurGecmisi (
    GecmisID INT IDENTITY(1,1) PRIMARY KEY,
    DovizKodu VARCHAR(10),
    EskiKur DECIMAL(18,4),
    YeniKur DECIMAL(18,4),
    Tarih DATE
);
INSERT INTO KurGecmisi (DovizKodu, EskiKur, YeniKur, Tarih) VALUES
('USD', 42.30, 42.50, '2024-01-01'),
('EUR', 49.00, 49.20, '2024-01-01'),
('GBP', 56.50, 56.80, '2024-01-01');

-- 15) Loglar
CREATE TABLE Loglar (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    TabloAdi NVARCHAR(50),
    IslemTipi NVARCHAR(20),
    Tarih DATETIME DEFAULT GETDATE()
);
INSERT INTO Loglar (TabloAdi, IslemTipi) VALUES
('Dovizler', 'INSERT'),
('CiftKurlari', 'UPDATE'),
('Islemler', 'DELETE');

-- 16) Raporlar
CREATE TABLE Raporlar (
    RaporID INT IDENTITY(1,1) PRIMARY KEY,
    RaporAdi NVARCHAR(50),
    Tarih DATE
);
INSERT INTO Raporlar (RaporAdi, Tarih) VALUES
('Gunluk Kur Raporu', '2024-01-01'),
('Aylik Ozet', '2024-01-31'),
('Yillik Analiz', '2024-12-31');
GO

-- ============================================
-- SELECT ILE TUM TABLOLARI CAGR
-- ============================================
SELECT * FROM Dovizler;
SELECT * FROM Ulkeler;
SELECT * FROM Bankalar;
SELECT * FROM Subeler;
SELECT * FROM Personeller;
SELECT * FROM Musteriler;
SELECT * FROM Hesaplar;
SELECT * FROM IslemTurleri;
SELECT * FROM Islemler;
SELECT * FROM DovizCiftleri;
SELECT * FROM CiftKurlari;
SELECT * FROM Alarmlar;
SELECT * FROM DovizBurosu;
SELECT * FROM KurGecmisi;
SELECT * FROM Loglar;
SELECT * FROM Raporlar;
GO

-- ============================================
-- VERI EKLEME
-- ============================================
INSERT INTO Dovizler (DovizKodu, DovizAdi, AlisFiyati, SatisFiyati)
VALUES ('CHF', 'Isvicre Frangi', 52.30, 52.65);

INSERT INTO Ulkeler (UlkeKodu, UlkeAdi)
VALUES ('CH', 'Isvicre');

INSERT INTO Bankalar (BankaAdi, UlkeKodu)
VALUES ('UBS Bank', 'CH');

INSERT INTO Subeler (SubeAdi, Sehir)
VALUES ('Zurich Sube', 'Zurich');

INSERT INTO Personeller (PersonelAdi, Gorev)
VALUES ('Anna Weber', 'Doviz Uzmani');

INSERT INTO Musteriler (MusteriAdi, UlkeKodu)
VALUES ('Peter Meier', 'CH');

INSERT INTO Hesaplar (HesapNo, DovizKodu, Bakiye)
VALUES ('CH004', 'CHF', 3000.00);

INSERT INTO IslemTurleri (TurAdi)
VALUES ('Iade');

INSERT INTO Islemler (HesapNo, TurAdi, Tutar)
VALUES ('CH004', 'Alis', 300.00);

INSERT INTO DovizCiftleri (CiftAdi, Aciklama)
VALUES ('CHF/TRY', 'Frang Turk Lirasi');

INSERT INTO CiftKurlari (CiftAdi, Kur, Tarih)
VALUES ('CHF/TRY', 52.30, '2024-01-02');

INSERT INTO Alarmlar (MusteriAdi, CiftAdi, HedefKur)
VALUES ('Peter Meier', 'CHF/TRY', 53.00);

INSERT INTO DovizBurosu (BuroAdi, Sehir)
VALUES ('Zurich Buro', 'Zurich');

INSERT INTO KurGecmisi (DovizKodu, EskiKur, YeniKur, Tarih)
VALUES ('CHF', 52.00, 52.30, '2024-01-02');

INSERT INTO Loglar (TabloAdi, IslemTipi)
VALUES ('Dovizler', 'INSERT');

INSERT INTO Raporlar (RaporAdi, Tarih)
VALUES ('Haftalik Ozet', '2024-01-07');
GO

-- ============================================
-- VERI SILME
-- ============================================
DELETE FROM Dovizler     WHERE DovizKodu = 'CHF';
DELETE FROM Ulkeler      WHERE UlkeKodu  = 'CH';
DELETE FROM Bankalar     WHERE BankaAdi  = 'UBS Bank';
DELETE FROM Subeler      WHERE SubeAdi   = 'Zurich Sube';
DELETE FROM Personeller  WHERE PersonelAdi = 'Anna Weber';
DELETE FROM Musteriler   WHERE MusteriAdi = 'Peter Meier';
DELETE FROM Hesaplar     WHERE HesapNo   = 'CH004';
DELETE FROM IslemTurleri WHERE TurAdi    = 'Iade';
DELETE FROM Islemler     WHERE HesapNo   = 'CH004';
DELETE FROM DovizCiftleri WHERE CiftAdi  = 'CHF/TRY';
DELETE FROM CiftKurlari  WHERE CiftAdi   = 'CHF/TRY';
DELETE FROM Alarmlar     WHERE MusteriAdi = 'Peter Meier';
DELETE FROM DovizBurosu  WHERE BuroAdi   = 'Zurich Buro';
DELETE FROM KurGecmisi   WHERE DovizKodu = 'CHF';
DELETE FROM Loglar       WHERE TabloAdi  = 'Dovizler' AND IslemTipi = 'INSERT';
DELETE FROM Raporlar     WHERE RaporAdi  = 'Haftalik Ozet';
GO