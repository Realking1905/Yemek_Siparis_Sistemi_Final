###### 1\. Proje Amacı Bu proje, klasik bir yemek sipariş otomasyonunu modern bir sosyal sorumluluk modülü olan "Askıda Yemek" sistemiyle birleştirmeyi amaçlamaktadır. Temel hedef, ölçeklenebilir, 3. Normal Form (3NF) kurallarına uygun ve veri bütünlüğü yüksek bir ilişkisel veritabanı mimarisi oluşturmaktır.

###### 

###### 

###### 2\. "Askıda Yemek" Modülü Nasıl Çalışır? Projenin en özgün kısmı olan bu modül, sistemin "beyni" olarak tasarlanan Trigger (Tetikleyici) mekanizması üzerine kurulmuştur:  Bağış Süreci: Hayırsever müşteriler, sipariş verirken durumunu "Askıda" olarak işaretler.  Otomatik Aktarım: Bir sipariş "Askıda" statüsüyle kaydedildiği an, arka planda çalışan trg\_AskidaYemekOtomasyon tetikleyicisi bu kaydı yakalar ve otomatik olarak AskidaYemekHavuzu tablosuna aktarır.  Gizlilik ve Kullanım: Bağışçılar kimliklerini gizli tutabilir. İhtiyaç sahipleri için tanımlanan Stored Procedure (sp\_AskidanYemekAl) ile havuzdaki yemekler sistemli bir şekilde düşürülür.  

###### 

###### 

###### 3\. Teknik Özellikler ve MimariVeritabanı tasarımı, Van YYÜ VTYS-1 dersi yönergesindeki tüm akademik kriterleri karşılamaktadır:  Veri Bütünlüğü: Primary Key ve Foreign Key kısıtlamalarıyla tablolar arası ilişkiler referans bütünlüğüne uygun olarak tasarlanmıştır.  Güvenlik ve Performans: \* Karmaşık sorgular View yapıları altına gizlenerek veri güvenliği sağlanmıştır.  Sık kullanılan kolonlara (Email, Ürün Adı vb.) Index tanımlanarak sorgu performansı artırılmıştır.  Soft Delete (Esnek Silme): Veriler fiziksel olarak silinmez; IsActive kolonu üzerinden pasife çekilerek veri geçmişi korunur.  

###### 

###### 

###### 4\. Yapay Zeka (AI) BeyanıBu projenin geliştirme sürecinde Gemini AI asistan olarak kullanılmıştır. Yapay zeka; SQL hatalarının giderilmesi, test verilerinin üretilmesi ve projenin akademik yönergeye uyumluluğunun denetlenmesi aşamalarında destek sağlamıştır. Tüm mimari kararlar ve kod uygulamaları tarafımdan analiz edilerek hayata geçirilmiştir.  

