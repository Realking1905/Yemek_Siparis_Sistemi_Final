CREATE DATABASE CevrimiciYemekSiparis;
GO
USE CevrimiciYemekSiparis;
GO

-- Müşteriler Tablosu
CREATE TABLE Musteriler (
    MusteriID INT PRIMARY KEY IDENTITY(1,1),
    Ad VARCHAR(50) NOT NULL,
    Soyad VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    IsActive BIT DEFAULT 1
);

-- Restoranlar Tablosu
CREATE TABLE Restoranlar (
    RestoranID INT PRIMARY KEY IDENTITY(1,1),
    RestoranAdi VARCHAR(100) NOT NULL,
    Adres TEXT NOT NULL,
    IsActive BIT DEFAULT 1
);

-- Kuryeler Tablosu
CREATE TABLE Kuryeler (
    KuryeID INT PRIMARY KEY IDENTITY(1,1),
    Ad VARCHAR(50) NOT NULL,
    Soyad VARCHAR(50) NOT NULL,
    AracTipi VARCHAR(20),
    IsActive BIT DEFAULT 1
);

-- Ürünler Tablosu
CREATE TABLE Urunler (
    UrunID INT PRIMARY KEY IDENTITY(1,1),
    RestoranID INT NOT NULL,
    UrunAdi VARCHAR(100) NOT NULL,
    Fiyat DECIMAL(10,2) NOT NULL,
    IsActive BIT DEFAULT 1,
    CONSTRAINT FK_Urun_Restoran FOREIGN KEY (RestoranID) REFERENCES Restoranlar(RestoranID)
);