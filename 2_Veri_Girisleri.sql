USE CevrimiciYemekSiparis;
GO

-- İstediğin Kurye Listesi
INSERT INTO Kuryeler (Ad, Soyad, AracTipi) VALUES 
('İsa', 'Acar', 'Motor'),
('Arafat', 'Çoban', 'Motor'),
('Diyar', 'Biçen', 'Bisiklet'),
('Harun', 'Al', 'Motor'),
('Sefa', 'Oğuz', 'Bisiklet');

-- Müşteri Kaydı
INSERT INTO Musteriler (Ad, Soyad, Email) VALUES 
('Veysel', 'Elibol', 'veysel.elibol@mail.com');

-- Test İçin Restoran ve Ürün
INSERT INTO Restoranlar (RestoranAdi, Adres) VALUES ('Başkanın Mutfağı', 'Van Merkez');
INSERT INTO Urunler (RestoranID, UrunAdi, Fiyat) VALUES (1, 'Van Kahvaltısı', 250.00);