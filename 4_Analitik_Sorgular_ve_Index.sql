-- =============================================
-- 4. GÜN: ANALİTİK SORGULAR VE İNDEKSLEME
-- =============================================
USE CevrimiciYemekSiparis;
GO

-- 1. ADIM: İNDEKSLEME (Yönerge Madde 32)
-- Aramaların hızlı yapılması için anlamlı indeksler
CREATE INDEX IX_Musteri_Email ON Musteriler(Email);
CREATE INDEX IX_Urun_Ad ON Urunler(UrunAdi);
GO

-- 2. ADIM: İLERİ DÜZEY SORGU 1 (JOIN - Sipariş Fişi)
-- 3 tabloyu bağlayan detaylı sorgu (Yönerge Madde 22)
SELECT 
    S.SiparisID,
    M.Ad + ' ' + M.Soyad AS Musteri,
    R.RestoranAdi,
    S.ToplamTutar,
    S.SiparisDurumu
FROM Siparisler S
INNER JOIN Musteriler M ON S.MusteriID = M.MusteriID
INNER JOIN Restoranlar R ON S.RestoranID = R.RestoranID;
GO

-- 3. ADIM: İLERİ DÜZEY SORGU 2 (GROUP BY - Analitik)
-- Restoranların toplam kazancını hesaplar (Yönerge Madde 23)
SELECT 
    R.RestoranAdi,
    COUNT(S.SiparisID) AS [Toplam Sipariş],
    SUM(S.ToplamTutar) AS [Toplam Ciro]
FROM Restoranlar R
LEFT JOIN Siparisler S ON R.RestoranID = S.RestoranID
GROUP BY R.RestoranAdi
HAVING SUM(S.ToplamTutar) > 0;
GO

-- 4. ADIM: İLERİ DÜZEY SORGU 3 (Subquery - Alt Sorgu)
-- Hiç bağış yapmamış müşterileri bulur (Yönerge Madde 24)
SELECT Ad, Soyad, Email
FROM Musteriler
WHERE MusteriID NOT IN (SELECT DISTINCT BagisciMusteriID FROM AskidaYemekHavuzu WHERE BagisciMusteriID IS NOT NULL);
GO