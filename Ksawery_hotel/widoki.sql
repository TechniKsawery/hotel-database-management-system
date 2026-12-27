-- Widok 1: wykaz klientów (imię i nazwisko) i dokonanych przez nich rezerwacji
CREATE OR ALTER VIEW rezerwacje_klientow AS
SELECT k.imie + ' ' + k.nazwisko AS dane_klienta,
	   r.od_kiedy rezerwacja_od,
	   r.do_kiedy rezerwacja_do,
	   CASE
		WHEN r.czy_anulowana = 1 THEN 'TAK'
		ELSE 'NIE'
	   END czy_anulowana,
	   p.nr_pokoju,
	   CONCAT(p.cena, N' zł') cena_pokoju,
	   tp.nazwa typ_pokoju
  FROM klienci k
  JOIN rezerwacje r ON k.id_klienta = r.id_klienta
  JOIN pokoje p ON p.id_pokoju = r.id_pokoju
  JOIN typy_pokoi tp ON tp.id_typu_pokoju = p.id_typu_pokoju;
GO

SELECT * FROM rezerwacje_klientow;
GO


-- Widok 2: wykaz klientów, którzy wykupili dodatkowe usługi
CREATE OR ALTER VIEW wykupione_uslugi_klientow AS
SELECT k.imie + ' ' + k.nazwisko dane_klienta,
	   r.od_kiedy,
	   r.do_kiedy,
	   w.data_uslugi,
	   u.nazwa,
	   CONCAT(u.cena, N' zł') cena
  FROM klienci k
  JOIN rezerwacje r ON k.id_klienta = r.id_klienta
  JOIN wykupione_uslugi w ON w.id_rezerwacji = r.id_rezerwacji
  JOIN uslugi u ON u.id_uslugi = w.id_uslugi;
GO

SELECT * FROM wykupione_uslugi_klientow;
GO
