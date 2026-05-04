use YBS2025;
create table kitaplar (
k_ýd int primary key not null,
k_ad nvarchar(50),
k_yazar nvarchar(100),
k_yayýnevi nvarchar(70),
k_tür nvarchar(90),
k_fiyat money,
k_stok int not null,
k_basýmyýlý int not null,
k_sayfasayýsý int not null)


Insert into kitaplar(k_ýd, k_ad, k_yazar, k_yayýnevi, k_tür, k_fiyat, k_stok, k_basýmyýlý, k_sayfasayýsý)
values (1, 'Suç ve Ceza', 'Fyodor Dostoyevski', 'iþ bankasý', 'roman', 120, 15, 1866, 560),
       (2, 'Kürk Mantolu Madonna', 'Sabahattin Ali', 'Yapý Kredi', 'roman', 85, 12, 1943, 160)
Insert into kitaplar(k_ýd, k_ad, k_yazar, k_yayýnevi, k_tür, k_fiyat, k_stok, k_basýmyýlý, k_sayfasayýsý)
values (3, 'Satranç', 'Stefan Zweig', 'Ýþ bankasý', 'roman', 70, 20, 1942, 96),
	   (4, 'Simyacý', 'Paulo Coelho', 'Can yayýnlarý', 'roman', 95, 18, 1988, 187),
	   (5, 'Hayvan Çiftliði', 'George Orwell', 'Sel yayýncýlýk', 'distopya', 90, 9, 1945, 152),
	   (6, 'Dönüþüm', 'Franz Kafka', 'Can yayýnlarý', 'klasik', 75, 11, 1915, 104),
	   (7, 'Ýçimizdeki Þeytan', 'Sabahattin Ali', 'Yapý kredi', 'roman', 90, 10, 1940, 220),
	   (8, 'Çalýkuþu', 'Reþat Nuri Güntekin', 'Ýnkýlap kitabevi', 'roman', 100, 15, 1922, 423),
	   (9, 'Yaprak Dökümü', 'Reþat Nuri Güntekin', 'Ýnkýlap kitabevi', 'roman', 95, 14, 1930, 380),
	   (10, 'Aþk-ý Memnu', 'Halit Ziya Uþaklýgil', 'can yayýnlarý', 'roman', 120, 8, 1899, 480),
	   (11, 'Mai ve Siyah', 'Halit Ziya Uþaklýgil', 'can yayýnlarý', 'roman', 110, 9, 1897, 372),
	   (12, 'Huzur', 'Ahmet Hamdi Tanpýnar', 'dergah yayýnlarý', 'roman', 125, 10, 1949, 456),
	   (13, 'Esir Þehrin Ýnsanlarý', 'Kemal Tahir', 'ithaki yayýnlarý', 'tarihi roman', 105, 11, 1956, 396),
	   (14, 'Devlet Ana', 'Kemal Tahir', 'ithaki yayýnlarý', 'tarihi roman', 140, 6, 1967, 624),
	   (15, 'Ýnce Memed', 'Yaþar Kemal', 'yapý kredi', 'roman', 150, 7, 1955, 430),
	   (16, 'Beyaz Kale', 'Orhan Pamuk', 'yapý kredi', 'roman', 160, 5, 1985, 288),
	   (17, 'Kara Kitap', 'Orhan Pamuk', 'yapý kredi', 'roman', 170, 4, 1990, 480),
	   (18, 'Kuyucaklý Yusuf', 'Sabahattin Ali', 'yapý kredi', 'roman', 100, 10, 1937, 180),
	   (19, 'Yalnýzýz', 'Peyami Safa', 'yapý kredi', 'roman', 85, 9, 1951, 275),
	   (20, 'Eylül', 'Mehmet Rauf', 'can yayýnlarý', 'roman', 85, 14, 1901, 300)
    
select * from kitaplar;

 --> KOLON EKLEME

Alter Table kitaplar
Add k_dil nvarchar(50);
Alter Table kitaplar
Add k_rafnumarasi int;

select * from kitaplar;

--> KOLON SÝLME

Alter Table kitaplar
Drop column k_dil;
select * from kitaplar;

--> KOLON DEÐÝÞTÝRME

Alter table kitaplar
Alter column k_fiyat decimal;

--> GÜNCELLEME

update kitaplar set k_yayýnevi='Can yayýnlarý'
where k_ýd=5;

update kitaplar set k_fiyat=210
where k_ýd=17;

update kitaplar set k_stok=2
where k_ýd=15;

--> SÝLMEK

Delete from kitaplar where k_ýd=18
delete from kitaplar where k_basýmyýlý=1951;
select * from kitaplar;

--

select * from kitaplar where k_tür='roman';
select k_ad, k_yazar from kitaplar;
select k_ad, k_yazar from kitaplar where k_yazar='Sebahattin Ali';

--

select * from kitaplar where k_ad LIKE 'S%';
select * from kitaplar where k_ad LIKE '%a%';
select * from kitaplar where k_ad LIKE '%e';

--> GROUP BY
-- Her yayýnevinin kaç kitabý olduðunu görmek

select k_yayýnevi, Count(*) as kitap_sayisi
from kitaplar
group by k_yayýnevi;

-- Kitap türüne göre ortalama fiyat hesaplamak

select k_tür, AVG(k_fiyat) as ortalama_fiyat
from kitaplar
group by k_tür;

-- Her kitap türündeki en yüksek basým yýlýný görmek

select k_tür, MAX(k_basýmyýlý) as en_yeni_basim
from kitaplar
group by k_tür;

--> ORDER BY
-- Kitaplarý en pahalýdan en ucuza sýralamak 

select * from kitaplar
order by k_fiyat DESC;

-- Kitaplarý stok miktarýna göre azdan çoða sýralamak

select * from kitaplar 
order by k_stok ASC;

-- Kitaplarý sayfa sayýsýna göre büyükten küçüðe sýralamak

select * from kitaplar
order by k_sayfasayýsý DESC;

-- Kitaplarý en yeni basým yýlýndan en eskiye doðru sýralamak

select * from kitaplar
order by k_basýmyýlý DESC;

-- 

select * from kitaplar 

-- JOÝN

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


--ALT SORGU SUBQUERY)

SELECT k_ad
FROM kitaplar
WHERE k_fiyat > (SELECT AVG(k_fiyat) FROM kitaplar);


SELECT k_ad, k_yayýnevi
FROM kitaplar
WHERE k_stok < (SELECT AVG(k_stok) FROM kitaplar);


SELECT k_ad, k_yazar, k_basýmyýlý
FROM kitaplar
WHERE k_basýmyýlý = (SELECT MIN(k_basýmyýlý) FROM kitaplar);

SELECT k_ad 
FROM kitaplar
WHERE k_fiyat = (SELECT MAX(k_fiyat) FROM kitaplar);


-- STRING FONKSÝYONLAR

SELECT k_ad, UPPER(k_ad) AS buyuk_harf_kitap_ad
FROM kitaplar;

SELECT k_ad, REPLACE(k_ad, 'roman', 'hikaye') AS yeni_k_ad
FROM kitaplar;

SELECT k_ad, LOWER(k_ad) AS kucuk_harf_kitap_ad
FROM kitaplar;

SELECT k_ad, SUBSTRING(k_ad, 1, 5) AS ilk_5_karakter
FROM kitaplar;

-- VIEW KULLANIMI 

CREATE VIEW vw_kitaplar_listesi AS
SELECT k_ýd, k_ad, k_fiyat
FROM kitaplar;
select * from vw_kitaplar_listesi

CREATE VIEW vw_pahali_kitaplar AS
SELECT k_ýd, k_ad, k_fiyat
FROM kitaplar
WHERE k_fiyat > 100;
select * from vw_pahali_kitaplar

CREATE VIEW vw_roman_kitaplar AS
SELECT k_ad, k_fiyat
FROM kitaplar
WHERE k_tür = 'Roman';
select * from vw_roman_kitaplar


-- HAVING 
--HAVING, GROUP BY ile gruplandýrýlmýþ sonuçlara koþul koymak için kullanýlan bir ifadedir.
--WHERE gruplandýrma öncesi satýrlara filtre uygular.
--HAVING ise gruplandýrma sonrasý oluþan gruplara filtre uygular.
--Yani, HAVING sayesinde toplam, sayý, ortalama gibi aggregate (toplama) fonksiyonlarla yapýlan hesaplamalar sonucu oluþan gruplar üzerinde koþul koyabilirsin.

SELECT 
k_tür,
COUNT(*) AS kitap_sayisi
FROM kitaplar
GROUP BY k_tür
HAVING COUNT(*) >= 2;

SELECT k_tür, COUNT(*) AS kitap_sayisi
FROM kitaplar
GROUP BY k_tür
HAVING COUNT(*) >= 3;

