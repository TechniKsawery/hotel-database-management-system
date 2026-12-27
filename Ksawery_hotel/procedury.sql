-- Procedura 1: dodawanie nowego klienta
CREATE OR ALTER PROCEDURE DodajKlienta
	@imie		 VARCHAR(30),
	@nazwisko	 VARCHAR(50),
	@plec		 VARCHAR(1),
	@pesel		 VARCHAR(11),
	@email		 VARCHAR(50),
	@nr_telefonu VARCHAR(9)
AS
BEGIN
	SET NOCOUNT ON;

	-- Walidacje: THROW przerywa procedurę, więc niepełny rekord nigdy nie trafi do INSERT.
	IF (@imie IS NULL)
		THROW 50001, N'Imię nie może być puste!', 1;

	IF (@nazwisko IS NULL)
		THROW 50002, N'Nazwisko nie może być puste!', 1;

	IF (@plec IS NULL)
		THROW 50003, N'Płeć musi posiadać wartość!', 1;

	IF (@pesel IS NULL)
		THROW 50004, N'Pesel nie może być pusty!', 1;

	IF (@nr_telefonu IS NULL)
		THROW 50005, N'Numer telefonu nie może być pusty!', 1;

	INSERT INTO klienci (imie, nazwisko, plec, pesel, email, nr_telefonu)
	VALUES (@imie, @nazwisko, @plec, @pesel, @email, @nr_telefonu);
END;
GO

-- Przykład wywołania
EXEC DodajKlienta 'Adam', 'Przyklad', 'M', '55555555555', 'adam.przyklad@example.com', '500000005';
GO

SELECT * FROM klienci;
GO


-- Procedura 2: sumuje opłaty rezerwacji (pokój + usługi + kary) i zapisuje wynik w tabeli rezerwacje
CREATE OR ALTER PROCEDURE SumujOplaty
	@id_rezerwacji INT
AS
BEGIN
	SET NOCOUNT ON;

	-- FLOAT, tak jak kolumny z cenami: INT ucinałby grosze.
	DECLARE @l_wynik FLOAT;

	SELECT @l_wynik = x.cena_pokoju + x.cena_uslug + x.kwota_kar
	FROM (
		SELECT
			(SELECT p.cena FROM pokoje p WHERE p.id_pokoju = r.id_pokoju) cena_pokoju,
			(SELECT ISNULL(SUM(u.cena), 0)
			   FROM uslugi u
			   JOIN wykupione_uslugi w ON w.id_uslugi = u.id_uslugi
			  WHERE w.id_rezerwacji = r.id_rezerwacji) cena_uslug,
			(SELECT ISNULL(SUM(k.kwota), 0)
			   FROM kary k
			   JOIN otrzymane_kary o ON o.id_kary = k.id_kary
			  WHERE o.id_rezerwacji = r.id_rezerwacji) kwota_kar
		  FROM rezerwacje r
		 WHERE r.id_rezerwacji = @id_rezerwacji
	) x;

	UPDATE rezerwacje
	   SET kwota_do_zaplaty = @l_wynik
	 WHERE id_rezerwacji = @id_rezerwacji;
END;
GO

-- Przykład wywołania: sumuje opłaty dla rezerwacji nr 2
EXEC SumujOplaty 2;
GO
