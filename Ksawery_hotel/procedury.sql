--procedura 1: dodawanie nowego klienta
CREATE OR ALTER PROCEDURE DodajKlienta
	@imie		 VARCHAR(30),
	@nazwisko	 VARCHAR(50),
	@plec		 VARCHAR(1),
	@pesel		 VARCHAR(11),
	@email		 VARCHAR(50),
	@nr_telefonu VARCHAR(9)

AS
BEGIN
	
	--walidacje
	IF(@imie IS NULL)
		BEGIN
			RAISERROR('Imi� nie mo�e by� puste!', 10, 11)
		END

	IF(@nazwisko IS NULL)
		BEGIN
			RAISERROR('Nazwisko nie mo�e by� puste!', 10, 11)
		END

	IF(@plec IS NULL)
		BEGIN
			RAISERROR('P�e� musi posiada� warto��!', 10, 11)
		END

	IF(@pesel IS NULL)
		BEGIN
			RAISERROR('Pesel nie mo�e by� pusty!', 10, 11)
		END

	IF(@nr_telefonu IS NULL)
		BEGIN
			RAISERROR('Numer telefonu nie mo�e by� pusty!', 10, 11)
		END

	INSERT INTO klienci (imie, nazwisko, plec, pesel, email, nr_telefonu)
	VALUES (@imie, @nazwisko, @plec, @pesel, @email, @nr_telefonu);

END;


--wywolanie procedury
EXEC DodajKlienta 'Adam', 'Przyklad', 'M', '55555555555', 'adam.przyklad@example.com', '500000005';


select * from klienci;







--procedura 2: sumuje wszystkie oplaty klienta i robi updata w tabeli ezerwacje
CREATE OR ALTER PROCEDURE SumujOplaty
	@id_rezerwacji		 int

AS
BEGIN

	DECLARE
	@l_wynik INT;


	SELECT @l_wynik = x.cena_pokoju + x.cena_uslug + x.kwota_kar
	FROM (
		select 
			(select cena from pokoje p where p.id_pokoju = r.id_pokoju) cena_pokoju,
			(select ISNULL(SUM(u.cena), 0) 
			   from uslugi u 
			   join wykupione_uslugi w on w.id_uslugi = u.id_uslugi
			   where w.id_rezerwacji = r.id_rezerwacji) cena_uslug,
			(select ISNULL(SUM(k.kwota), 0)  
			   from kary k
			   join otrzymane_kary o on o.id_kary = k.id_kary
			   where o.id_rezerwacji = r.id_rezerwacji) kwota_kar
		  from rezerwacje r
		 where r.id_rezerwacji = @id_rezerwacji
	) x;

	UPDATE rezerwacje
	   SET kwota_do_zaplaty = @l_wynik
	 WHERE id_rezerwacji = @id_rezerwacji;
END;

--wywo�anie procedury: sumuje op�aty dla rezerwacji nr 2
EXEC SumujOplaty 2;










