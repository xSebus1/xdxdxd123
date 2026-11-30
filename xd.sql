SELECT nazwa, cena_netto FROM produkty WHERE aktywny = 1 AND cena_netto > 1000 ORDER BY cena_netto DESC
SELECT nazwa, marka, cena_netto FROM produkty ORDER BY cena_netto DESC LIMIT 10;
SELECT imie, nazwisko, miasto, email, data_urodzenia FROM klienci WHERE miasto = 'Lublin' OR miasto = 'Kraków' AND data_urodzenia < 1990-01-01 ORDER BY nazwisko
SELECT nazwa, marka, cena_netto FROM produkty WHERE cena_netto BETWEEN 300 AND 1500 ORDER BY marka ASC, cena_netto DESC
SELECT * FROM produkty WHERE marka IN('SONY','JBL', 'Bose') AND cena_netto BETWEEN 300 AND 1500 ORDER BY marka ASC, cena_netto DESC
SELECT id_zamowienia, data_zamowienia, metoda_platnosci FROM zamowienia WHERE status = 'anulowane' AND data_zamowienia >= '2025-01-01' AND data_zamowienia < '2026-01-01' ORDER BY data_zamowienia DESC;
SELECT DISTINCT miasto FROM klienci ORDER BY miasto ASC;
SELECT kod_produktu, nazwa, data_dodania FROM produkty WHERE stan_magazynowy = 0 AND aktywny = 1
SELECT UPPER(CONCAT(imie, " ", nazwisko)) as imie_nazwisko from klienci LIMIT 20;
SELECT nazwa, LENGTH(nazwa) as dlugosc from produkty WHERE LENGTH(nazwa) > 25 ORDER by LENGTH(nazwa) DESC
SELECT LOWER(CONCAT(imie, " ", nazwisko)) as login, id_klienta, imie, nazwisko from klienci LIMIT 15;
SELECT SUBSTRING_INDEX(email, '@', -1) AS email, COUNT(*) AS l_klientow FROM klienci GROUP BY email ORDER BY l_klientow DESC;
SELECT id_produktu, kod_produktu, LEFT(kod_produktu, 3) AS przedrostek, CAST(SUBSTRING(kod_produktu, 5) AS UNSIGNED) AS numer FROM produkty ORDER BY id_produktu ASC LIMIT 20;
SELECT id_produktu, nazwa, REPLACE(LOWER(nazwa), ' ', '-') AS slug FROM produkty ORDER BY id_produktu ASC LIMIT 10;
SELECT id_zamowienia, data_zamowienia, uwagi FROM zamowienia WHERE uwagi LIKE 'faktur%' OR uwagi LIKE '% faktur%';
SELECT LPAD(id_klienta, 6, '0') AS numer_klienta, imie, nazwisko FROM klienci WHERE id_klienta BETWEEN 1 AND 12;
SELECT id_klienta, CONCAT(UPPER(LEFT(imie, 1)), '.', UPPER(LEFT(nazwisko, 1)), '.') AS inicjal, UPPER(LEFT(miasto, 3)) AS miasto FROM klienci WHERE id_klienta BETWEEN 1 AND 10;
SELECT imie, nazwisko, CONCAT_WS(', ', kod_pocztowy, miasto) AS adres FROM klienci WHERE nazwisko LIKE '%ska' AND miasto = 'Warszawa';
