--tiggery
/*
Rodzaje
1. PRZED
a) wstawieniem danych
b) aktualizacja danych
c) usunieciem danych

2. PO
a) wstawieniu danych
b) aktualizacji danych
c) usunieciu danych
*/

--trigger 1
CREATE OR ALTER TRIGGER BI_KLIENCI ON KLIENCI
INSTEAD OF INSERT
AS

BEGIN

	DECLARE
	@pesel BIGINT;

	SELECT @pesel = CAST(pesel AS bigint)
	FROM inserted;

	IF (@pesel IS NULL)
		BEGIN
			RAISERROR('Pesel nie mo¿e byæ pusty!', 10, 11);
		END
	ELSE IF (LEN(@pesel) != 11)
		BEGIN
			PRINT CONCAT('Pesel musi mieæ 11 znaków a obecnie ma ' , LEN(@pesel), ' znaków');
		END
	ELSE
		--PRINT CONCAT('@pesel ' , @pesel);
		INSERT INTO klienci (pesel) VALUES(CAST(@pesel AS varchar)  );
	

END

--wywo³anie b³edu
INSERT INTO klienci (imie, nazwisko, plec, pesel, email, nr_telefonu)
VALUES  ('Tomek', 'Testowy', 'M', '211441421', NULL, '123456789');


----------------------------------------------------
--trigger 2
CREATE OR ALTER TRIGGER BI_REZERWACJE ON REZERWACJE
INSTEAD OF INSERT
AS
BEGIN

	DECLARE
	@id_pokoju INT,
	@ile	   INT;

	SELECT @id_pokoju = id_pokoju	
	FROM inserted;

	Select @ile = COUNT(*)
	 from pokoje
	 where id_pokoju = @id_pokoju;

	IF (@ile < 1)
		BEGIN
			PRINT CONCAT('W bazie danych nie ma pokoju o id ' , @id_pokoju);
		END
END



--wywo³anie b³edu
INSERT INTO rezerwacje (id_klienta, id_pokoju, od_kiedy, do_kiedy, zameldowanie, wymeldowanie, czy_anulowana, kwota_do_zaplaty)
VALUES (1, 136, GETDATE(), GETDATE() + 7, GETDATE(), NULL, 0, 1);