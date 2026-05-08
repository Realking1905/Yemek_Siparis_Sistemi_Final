-- =============================================
-- 3. GÜN: PROGRAMLANABİLİRLİK VE OTOMASYON
-- =============================================
USE CevrimiciYemekSiparis;
GO

-- 1. ADIM: Eski tabloyu ve trigger'ı temizleyelim (Hata almamak için)
IF OBJECT_ID('trg_AskidaYemekOtomasyon', 'TR') IS NOT NULL DROP TRIGGER trg_AskidaYemekOtomasyon;
IF OBJECT_ID('AskidaYemekHavuzu', 'U') IS NOT NULL DROP TABLE AskidaYemekHavuzu;
IF OBJECT_ID('vw_AktifSistemOzeti', 'V') IS NOT NULL DROP VIEW vw_AktifSistemOzeti;
IF OBJECT_ID('sp_AskidanYemekAl', 'P') IS NOT NULL DROP PROCEDURE sp_AskidanYemekAl;
GO

-- 2. ADIM: ASKIDA YEMEK HAVUZU TABLOSU
-- Yönerge Madde 7: Kimlik gizleme desteği eklendi.
CREATE TABLE AskidaYemekHavuzu (
    AskidaID INT PRIMARY KEY IDENTITY(1,1),
    RestoranID INT NOT NULL,
    UrunAdi VARCHAR(100) NOT NULL,
    BagisciMusteriID INT NULL, -- Kimlik gizleme için NULL bırakılabilir 
    Durum VARCHAR(20) DEFAULT 'Beklemede', 
    BagisTarihi DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Askida_Restoran FOREIGN KEY (RestoranID) REFERENCES Restoranlar(RestoranID)
);
GO

-- 3. ADIM: GÖRÜNÜM (VIEW) - Yönerge Madde 26
CREATE VIEW vw_AktifSistemOzeti AS
SELECT 
    R.RestoranAdi,
    U.UrunAdi,
    U.Fiyat,
    K.Ad + ' ' + K.Soyad AS [Kurye Sorumlusu]
FROM Restoranlar R
JOIN Urunler U ON R.RestoranID = U.RestoranID
CROSS JOIN Kuryeler K
WHERE R.IsActive = 1 AND U.IsActive = 1 AND K.IsActive = 1;
GO

-- 4. ADIM: TETİKLEYİCİ (TRIGGER) - Yönerge Madde 29
CREATE TRIGGER trg_AskidaYemekOtomasyon
ON Siparisler
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO AskidaYemekHavuzu (RestoranID, UrunAdi, BagisciMusteriID)
    SELECT RestoranID, 'Bağış Yemek', MusteriID
    FROM inserted
    WHERE SiparisDurumu = 'Askıda';
END;
GO

-- 5. ADIM: STORED PROCEDURE - Yönerge Madde 8 & 30
CREATE PROCEDURE sp_AskidanYemekAl
    @AskidaID INT
AS
BEGIN
    UPDATE AskidaYemekHavuzu
    SET Durum = 'Kullanıldı'
    WHERE AskidaID = @AskidaID AND Durum = 'Beklemede';
    PRINT 'Yemek havuzdan başarıyla düşüldü.';
END;
GO