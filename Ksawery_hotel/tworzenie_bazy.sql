IF DB_ID('baza_hotel') IS NULL
BEGIN
	CREATE DATABASE baza_hotel;
END;
GO

USE baza_hotel;
GO

CREATE SEQUENCE gen_klienci
START WITH 1
INCREMENT BY 1;

-- tworzenie tabeli klienci
CREATE TABLE klienci
(
	id_klienta INT			DEFAULT (NEXT VALUE FOR gen_klienci ) NOT NULL,
	imie	   VARCHAR(30)										  NOT NULL,
	nazwisko   VARCHAR(50)										  NOT NULL,
	plec	   VARCHAR(1)										  NOT NULL,
	pesel	   VARCHAR(11)										  NOT NULL,
	email	   VARCHAR(50),
	nr_telefonu VARCHAR(9)										  NOT NULL
);

--PK
ALTER TABLE klienci ADD
CONSTRAINT klienci_pk
PRIMARY KEY (id_klienta);

--CHECK
ALTER TABLE klienci ADD
CONSTRAINT klienci_chk1
CHECK (plec IN ('K', 'M') );


ALTER TABLE klienci ADD
CONSTRAINT klienci_chk2
CHECK ( LEN(pesel) = 11   );

ALTER TABLE klienci ADD
CONSTRAINT klienci_u1
UNIQUE (imie, nazwisko, pesel);


-----------------------------------------------------------------------
--TYPY_POKOI
CREATE SEQUENCE gen_typy_pokoi
START WITH 1
INCREMENT BY 1;


--tabela
CREATE TABLE typy_pokoi
(
	id_typu_pokoju	INT			DEFAULT (NEXT VALUE FOR gen_typy_pokoi) NOT NULL,
	nazwa			VARCHAR(30)										    NOT NULL,
	opis			VARCHAR(2000)					
);

ALTER TABLE typy_pokoi ADD
CONSTRAINT typy_pokoi_pk
PRIMARY KEY (id_typu_pokoju);

ALTER TABLE typy_pokoi ADD
CONSTRAINT typy_pokoi_u1
UNIQUE (nazwa);


-----------------------------------------------------------------------
----KARY
CREATE SEQUENCE gen_kary
START WITH 1
INCREMENT BY 1;
----TABELKA
CREATE TABLE kary 
(
	id_kary INT DEFAULT(NEXT VALUE FOR gen_kary) NOT NULL,
	nazwa VARCHAR(30) NOT NULL,
	kwota FLOAT NOT NULL,
	opis VARCHAR(1000)
);

ALTER TABLE kary ADD
CONSTRAINT kary_pk
PRIMARY KEY (id_kary);

ALTER TABLE kary ADD 
CONSTRAINT kary_chck1
CHECK (kwota > 0);





-----------------------------------------------------------------------
--USLUGI
CREATE SEQUENCE gen_uslugi 
START WITH 1
INCREMENT BY 1;
---TABELKA
CREATE TABLE uslugi
(
	id_uslugi INT DEFAULT(NEXT VALUE FOR gen_uslugi) NOT NULL,
	nazwa VARCHAR(30) NOT NULL,
	cena FLOAT NOT NULL,
	opis VARCHAR(1000)
);
ALTER TABLE uslugi ADD
CONSTRAINT uslugi_pk
PRIMARY KEY (id_uslugi);

ALTER TABLE uslugi ADD
CONSTRAINT uslugi_u1
UNIQUE (nazwa);

ALTER TABLE uslugi ADD
CONSTRAINT uslugi_chck1
CHECK (cena > 0);






-----------------------------------------------------------------------
--POKOJE
CREATE SEQUENCE gen_pokoje 
START WITH 1
INCREMENT BY 1;
--TABELKA
CREATE TABLE pokoje 
(
	id_pokoju INT DEFAULT(NEXT VALUE FOR gen_pokoje) NOT NULL,
	nr_pokoju INT NOT NULL,
	cena FLOAT NOT NULL,
	ilosc_lozek INT NOT NULL,
	ilosc_osob INT NOT NULL, 
	id_typu_pokoju INT NOT NULL
);
ALTER TABLE pokoje ADD
CONSTRAINT pokoje_pk
PRIMARY KEY (id_pokoju);

ALTER TABLE pokoje ADD
CONSTRAINT pokoje_chck1
CHECK (cena > 0);

ALTER TABLE pokoje ADD
CONSTRAINT pokoje_chck2
CHECK (ilosc_lozek > 0);

ALTER TABLE pokoje ADD
CONSTRAINT pokoje_chck3
CHECK (ilosc_osob > 0);

ALTER TABLE pokoje ADD
CONSTRAINT pokoje_u1
UNIQUE (nr_pokoju);

ALTER TABLE pokoje ADD
CONSTRAINT pokoje_fk1
FOREIGN KEY (id_typu_pokoju)
REFERENCES typy_pokoi (id_typu_pokoju);







-----------------------------------------------------------------------
--REZERWACJE
CREATE SEQUENCE gen_rezerwacje 
START WITH 1
INCREMENT BY 1
---TANELKA
CREATE TABLE rezerwacje
(
id_rezerwacji INT DEFAULT(NEXT VALUE FOR gen_rezerwacje) NOT NULL,
id_klienta INT NOT NULL,
id_pokoju INT NOT NULL,
od_kiedy DATE DEFAULT GETDATE() NOT NULL,
do_kiedy DATE,
zameldowanie DATE DEFAULT GETDATE() NOT NULL,
wymeldowanie DATE,
czy_anulowana BIT,
	kwota_do_zaplaty FLOAT NOT NULL
);
ALTER TABLE rezerwacje ADD
CONSTRAINT rezerwacje_pk
PRIMARY KEY (id_rezerwacji);

ALTER TABLE rezerwacje ADD
CONSTRAINT rezerwacje_chck1
CHECK (kwota_do_zaplaty > 0);

ALTER TABLE rezerwacje ADD
CONSTRAINT rezerwacje_fk1
FOREIGN KEY (id_klienta)
REFERENCES klienci (id_klienta);

ALTER TABLE rezerwacje ADD
CONSTRAINT rezerwacje_fk2
FOREIGN KEY (id_pokoju)
REFERENCES pokoje (id_pokoju);


ALTER TABLE rezerwacje ADD
CONSTRAINT rezerwacje_u1
UNIQUE (od_kiedy, do_kiedy, id_pokoju);


-----------------------------------------------------------------------
--WYKUPIONE_USLUGI
CREATE SEQUENCE gen_wykupione_uslugi
START WITH 1
INCREMENT BY 1
------TABELKA---
CREATE TABLE wykupione_uslugi
( 
id_wykupionej_uslugi INT DEFAULT (NEXT VALUE FOR gen_wykupione_uslugi) NOT NULL,
id_uslugi INT NOT NULL,
id_rezerwacji INT NOT NULL,
data_uslugi DATE DEFAULT GETDATE() NOT NULL
);

ALTER TABLE wykupione_uslugi ADD
CONSTRAINT wykupione_uslugi_pk
PRIMARY KEY (id_wykupionej_uslugi);

ALTER TABLE wykupione_uslugi ADD
CONSTRAINT wykupione_uslugi_fk1
FOREIGN KEY (id_uslugi)
REFERENCES uslugi (id_uslugi);

ALTER TABLE wykupione_uslugi ADD
CONSTRAINT wykupione_uslugi_fk2
FOREIGN KEY (id_rezerwacji)
REFERENCES rezerwacje (id_rezerwacji);








-----------------------------------------------------------------------
--OTRZYMANE_KARY
CREATE SEQUENCE gen_otrzymane_kary
START WITH 1
INCREMENT BY 1
----TABELKA
CREATE TABLE otrzymane_kary 
(
id_otrzymanej_kary INT DEFAULT (NEXT VALUE FOR gen_otrzymane_kary) NOT NULL,
id_rezerwacji INT NOT NULL,
id_kary INT NOT NULL,
data_kary DATE DEFAULT GETDATE() NOT NULL
);

ALTER TABLE otrzymane_kary ADD
CONSTRAINT otrzymane_kary_pk
PRIMARY KEY (id_otrzymanej_kary);

ALTER TABLE otrzymane_kary ADD
CONSTRAINT  otrzymane_kary_fk1
FOREIGN KEY (id_rezerwacji)
REFERENCES rezerwacje (id_rezerwacji);

ALTER TABLE otrzymane_kary ADD
CONSTRAINT otrzymane_kary_fk2
FOREIGN KEY (id_kary)
REFERENCES kary (id_kary);

-----------------------------------------------------------------------
--PLATNOSCI
CREATE SEQUENCE gen_platnosci
START WITH 1
INCREMENT BY 1
---TABELKA
CREATE TABLE platnosci 
(
id_platnosci INT DEFAULT (NEXT VALUE FOR gen_platnosci) NOT NULL,
id_rezerwacji INT NOT NULL,
kwota_do_zaplaty FLOAT NOT NULL,
status_platnosci VARCHAR(1) NOT NULL,
data_platnosci DATE DEFAULT GETDATE() NOT NULL
);

ALTER TABLE platnosci ADD
CONSTRAINT platnosci_pk
PRIMARY KEY (id_platnosci);

ALTER TABLE platnosci ADD
CONSTRAINT platnosci_fk1
FOREIGN KEY (id_rezerwacji)
REFERENCES rezerwacje (id_rezerwacji);

ALTER TABLE platnosci ADD
CONSTRAINT platnosci_chck1
CHECK (kwota_do_zaplaty > 0);

ALTER TABLE platnosci ADD
CONSTRAINT platnosci_chck2
CHECK (status_platnosci  IN ('z', 'n')  );

ALTER TABLE platnosci ADD
CONSTRAINT platnosci_u1
UNIQUE (id_rezerwacji, status_platnosci);




