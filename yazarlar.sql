use YBS2025;
CREATE TABLE yazarlarr (
y_id INT PRIMARY KEY,
y_ad NVARCHAR(50),
y_soyad NVARCHAR(50),
y_ulke NVARCHAR(200),
y_dogumtarihi DATE,
y_eposta NVARCHAR(200),
y_telefon NVARCHAR(20) NOT NULL
);

select * from yazarlarr;

INSERT INTO yazarlarr(y_id, y_ad, y_soyad, y_ulke, y_eposta, y_telefon)
VALUES (1, 'Yaþar', 'Kemal', 'Türkiye', 'yasar.kemal@example.com', 05001),
       (2, 'Orhan', 'Pamuk', 'Türkiye', 'orhan.pamuk@example.com', 05002),
       (3, 'Sabahattin', 'Ali', 'Türkiye', 'sabahattin.ali@example.com', 05003),
       (4, 'Halide', 'Edib Adývar', 'Türkiye', 'halide.edib@example.com', 05004),
       (5, 'Aziz', 'Nesin','Türkiye', 'aziz.nesin@example.com', 05005556677),
       (6, 'Ahmet Hamdi', 'Tanpýnar', 'Türkiye', 'ahmet.tanpinar@example.com', 05007),
       (7, 'Reþat Nuri', 'Güntekin', 'Türkiye', 'resat.nuri@example.com', 05008),
       (8, 'Sait Faik', 'Abasýyanýk','Türkiye', 'sait.faik@example.com', 05003),
       (9, 'Nazým', 'Hikmet', 'Türkiye', 'nazim.hikmet@example.com', 05009),
       (10, 'Attila', 'Ýlhan', 'Türkiye', 'attila.ilhan@example.com', 05001),
       (11, 'Oðuz', 'Atay','Türkiye', 'oguz.atay@example.com', 05002),
       (12, 'Peyami', 'Safa','Türkiye', 'peyami.safa@example.com', 05003),
       (13, 'Zülfü', 'Livaneli', 'Türkiye', 'zulfu.livaneli@example.com', 05004),
       (14, 'Elif', 'Þafak', 'Türkiye', 'elif.safak@example.com', 05004),
       (15, 'Buket', 'Uzuner', 'Türkiye', 'buket.uzuner@example.com', 05005),
       (16, 'Ayþe', 'Kulin',  'Türkiye', 'ayse.kulin@example.com', 05006),
       (17, 'Latife', 'Tekin','Türkiye', 'latife.tekin@example.com', 05007),
       (18, 'Refik Halit', 'Karay', 'Türkiye', 'refik.karay@example.com', 05008),
       (19, 'Mehmet', 'Rauf', 'Türkiye', 'mehmet.rauf@example.com', 05008),
       (20, 'Hüseyin Rahmi', 'Gürpýnar', 'Türkiye', 'huseyin.gurpinar@example.com', 05009),
       (21, 'Fakir', 'Baykurt', 'Türkiye', 'fakir.baykurt@example.com', 05001);

select * from yazarlarr;

ALTER TABLE yazarlarr
ADD y_maas DECIMAL(10,2);
ALTER TABLE yazarlarr
ADD y_medeniDurum NVARCHAR(20);

ALTER TABLE yazarlarr
DROP COLUMN y_dogumtarihi;

ALTER TABLE yazarlarr
ALTER COLUMN ad NVARCHAR(150);



UPDATE yazarlarr
SET y_eposta = 'orhan.pamuk@yazarlar.com'
WHERE y_id = 2;


UPDATE yazarlarr
SET y_telefon = '05301112233'
WHERE y_soyad = 'Adývar';


UPDATE yazarlarr
SET y_ulke = 'Türkiye'
WHERE y_id = 4;

DELETE FROM yazarlarr
WHERE y_soyad = 'Uzuner';

-- 1) Adý 's' harfiyle baþlayan yazarlar
SELECT * FROM yazarlarr
WHERE y_ad LIKE 's%';

-- 2) Adýnýn içinde 's' harfi geçen yazarlar
SELECT * FROM yazarlarr
WHERE y_ad LIKE '%s%';

-- 3) Adý 's' harfiyle biten yazarlar
SELECT * FROM yazarlarr
WHERE y_ad LIKE '%s';

-- GROUP BY

SELECT y_ulke, COUNT(*) AS yazar_sayisi
FROM yazarlarr
GROUP BY y_ulke;


SELECT y_telefon, COUNT(*) AS tekrar_sayisi
FROM yazarlarr
GROUP BY y_telefon
HAVING COUNT(*) > 1;

SELECT 
y_ulke,
AVG(CAST(y_telefon AS INT)) AS ortalama_telefon
FROM yazarlarr
GROUP BY y_ulke;

SELECT 
y_ulke,
MAX(CAST(y_telefon AS INT)) AS en_buyuk_telefon
FROM yazarlarr
GROUP BY y_ulke;


-- ORDER BY

-- 1. Yazar adlarýný alfabetik sýrayla listele
SELECT * 
FROM yazarlarr
ORDER BY y_ad ASC;

-- 2. Yazar soyadlarýný tersten (Z-A) sýrala
SELECT * 
FROM yazarlarr
ORDER BY y_soyad DESC;

-- 3. Ülkeye göre sýrala, ayný ülkedeki yazarlarý ada göre sýrala
SELECT * 
FROM yazarlarr
ORDER BY y_ulke ASC, y_ad ASC;

-- 4. E-posta adreslerini uzunluðuna göre sýrala (kýsa olanlar önce)
SELECT * 
FROM yazarlarr
ORDER BY LEN(y_eposta) ASC;

 -- JOIN
 
SELECT y.y_ad, y.y_soyad, k.k_ad
FROM yazarlarr y
INNER JOIN kitaplar k ON y.y_id = k.k_ýd
WHERE y.y_id = 2;

SELECT y.y_ad, y.y_soyad, k.k_ad
FROM yazarlarr y
RIGHT JOIN kitaplar k ON y.y_id = k.k_ýd;


SELECT y.y_ad, y.y_soyad, k.k_ad
FROM yazarlarr y
LEFT JOIN kitaplar k ON y.y_id = k.k_ýd;

SELECT y.y_ad, y.y_soyad, k.k_ad
FROM yazarlarr y
INNER JOIN kitaplar k ON y.y_id = k.k_ýd;

-- ALT SORGU (SUBQUERY)

SELECT y_ad, y_soyad 
FROM yazar
WHERE CONCAT(y_ad, ' ', y_soyad) IN (
SELECT k_yazar 
FROM kitaplar 
WHERE k_sayfasayýsý = (SELECT MAX(k_sayfasayýsý) FROM kitaplar)
);


SELECT * 
FROM kitaplar 
WHERE k_yazar IN (
SELECT CONCAT(y_ad, ' ', y_soyad) 
FROM yazar 
WHERE y_ulke = 'Türkiye'
);


SELECT * 
FROM kitaplar 
WHERE k_yazar = (
SELECT TOP 1 k_yazar 
FROM kitaplar 
GROUP BY k_yazar 
ORDER BY COUNT(*) DESC
);

SELECT DISTINCT y.y_ad, y.y_soyad, y.y_eposta
FROM yazar y
WHERE CONCAT(y.y_ad, ' ', y.y_soyad) IN (
SELECT k_yazar FROM kitaplar WHERE k_sayfasayýsý > 200
);

-- STRÝNG FONKSÝYON

SELECT CONCAT(y_ad, ' ', y_soyad, ' - ', y_ulke) AS yazar_bilgi
FROM yazar;


SELECT y_ad, SUBSTRING(UPPER(y_ad), 1, 3) AS ilk_uc_buyuk
FROM yazar;


SELECT y_eposta, REPLACE(y_eposta, 'example.com', 'kitaplar.com') AS guncel_eposta
FROM yazar;


SELECT y_ad, y_soyad, LEN(y_ad) AS ad_uzunlugu
FROM yazar
WHERE LEN(y_ad) > 5;


-- VÝEW KULLANIMI

CREATE VIEW yazarlarr_bilgi_view AS
SELECT 
y_id,
y_ad,
y_soyad,
y_telefon
FROM yazarlarr;
select * from yazarlarr_bilgi_view

CREATE VIEW yazarlarr_eposta_view AS
SELECT 
y_ad + ' ' + y_soyad AS ad_soyad,
y_eposta
FROM yazarlarr;
select * from yazarlarr_eposta_view


CREATE VIEW yazarlarr_alfabetik_view AS
SELECT 
y_id,
y_ad,
y_soyad
FROM yazarlarr
ORDER BY y_ad;
select * from yazarlarr_alfabetik_view

--HAVING, GROUP BY ile gruplandýrýlmýþ sonuçlara koþul koymak için kullanýlan bir ifadedir.
--WHERE gruplandýrma öncesi satýrlara filtre uygular.
--HAVING ise gruplandýrma sonrasý oluþan gruplara filtre uygular.
--Yani, HAVING sayesinde toplam, sayý, ortalama gibi aggregate (toplama) fonksiyonlarla yapýlan hesaplamalar sonucu oluþan gruplar üzerinde koþul koyabilirsin.


SELECT 
y.y_id,
y.y_ad,
y.y_soyad,
AVG(k.k_fiyat) AS ortalama_fiyat
FROM yazarlarr y
JOIN kitaplar k ON y.y_id = k.k_ýd
GROUP BY y.y_id, y.y_ad, y.y_soyad
HAVING AVG(k.k_fiyat) > 100;


SELECT y.y_id, y.y_ad, y.y_soyad, COUNT(k.k_ýd) AS kitap_sayisi
FROM yazarlarr y
LEFT JOIN kitaplar k ON y.y_id = k.k_ýd
GROUP BY y.y_id, y.y_ad, y.y_soyad
HAVING COUNT(k.k_ýd) >= 1;