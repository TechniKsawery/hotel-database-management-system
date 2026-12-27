/*
Triggery

Rodzaje
1. ZAMIAST (INSTEAD OF)
	a) wstawienia danych
	b) aktualizacji danych
	c) usunięcia danych

2. PO (AFTER)
	a) wstawieniu danych
	b) aktualizacji danych
	c) usunięciu danych

Oba triggery działają na całym zbiorze "inserted", więc obsługują też INSERT z wieloma wierszami.
*/

-- Trigger 1: pilnuje, by PESEL składał się z dokładnie 11 cyfr
CREATE OR ALTER TRIGGER BI_KLIENCI ON klienci
INSTEAD OF INSERT
AS
BEGIN
	SET NOCOUNT ON;

	IF EXISTS (SELECT 1 FROM inserted WHERE pesel IS NULL)
		THROW 50010, N'Pesel nie może być pusty!', 1;

	IF EXISTS (SELECT 1 FROM inserted WHERE LEN(pesel) <> 11 OR pesel LIKE '%[^0-9]%')
		THROW 50011, N'Pesel musi składać się z dokładnie 11 cyfr!', 1;

	INSERT INTO klienci (imie, nazwisko, plec, pesel, email, nr_telefonu)
	SELECT imie, nazwisko, plec, pesel, email, nr_telefonu
	  FROM inserted;
END;
GO

-- Wywołanie błędu 50011 (za krótki PESEL)
BEGIN TRY
	INSERT INTO klienci (imie, nazwisko, plec, pesel, email, nr_telefonu)
	VALUES ('Tomek', 'Testowy', 'M', '211441421', NULL, '123456789');
END TRY
BEGIN CATCH
	PRINT ERROR_MESSAGE();
END CATCH;
GO


----------------------------------------------------
-- Trigger 2: nie pozwala zarezerwować nieistniejącego pokoju
CREATE OR ALTER TRIGGER BI_REZERWACJE ON rezerwacje
INSTEAD OF INSERT
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE @id_pokoju INT, @komunikat NVARCHAR(200);

	SELECT TOP 1 @id_pokoju = i.id_pokoju
	  FROM inserted i
	 WHERE NOT EXISTS (SELECT 1 FROM pokoje p WHERE p.id_pokoju = i.id_pokoju);

	IF (@id_pokoju IS NOT NULL)
	BEGIN
		SET @komunikat = CONCAT(N'W bazie danych nie ma pokoju o id ', @id_pokoju);
		THROW 50020, @komunikat, 1;
	END;

	INSERT INTO rezerwacje (id_klienta, id_pokoju, od_kiedy, do_kiedy, zameldowanie, wymeldowanie, czy_anulowana, kwota_do_zaplaty)
	SELECT id_klienta, id_pokoju, od_kiedy, do_kiedy, zameldowanie, wymeldowanie, czy_anulowana, kwota_do_zaplaty
	  FROM inserted;
END;
GO

-- Wywołanie błędu 50020 (pokój 136 nie istnieje)
BEGIN TRY
	INSERT INTO rezerwacje (id_klienta, id_pokoju, od_kiedy, do_kiedy, zameldowanie, wymeldowanie, czy_anulowana, kwota_do_zaplaty)
	VALUES (1, 136, GETDATE(), GETDATE() + 7, GETDATE(), NULL, 0, 1);
END TRY
BEGIN CATCH
	PRINT ERROR_MESSAGE();
END CATCH;
GO
