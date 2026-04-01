--DODAWANIE KLIENTOW
INSERT INTO klienci (imie, nazwisko, plec, pesel, email, nr_telefonu)
VALUES 
('Jan', 'Testowy', 'M', '11111111111', 'jan.testowy@example.com', '500000001'),
('Anna', 'Przykladowa', 'K', '22222222222', 'anna.przykladowa@example.com', '500000002'),
('Piotr', 'Demo', 'M', '33333333333', 'piotr.demo@example.com', '500000003'),
('Ewa', 'Portfolio', 'K', '44444444444', 'ewa.portfolio@example.com', '500000004');

--DODAWANIE DANYCH DO TYPOW POKOI
INSERT INTO typy_pokoi (nazwa, opis)
VALUES 
('Standard', 'wyposarzenie standardowe'),
('Premium', NULL),
('Apartament', NULL),
('Ekonomiczny', NULL);


--DODAWANIE DANYCH DO TABELKI POKOJE 
INSERT INTO pokoje (nr_pokoju, cena, ilosc_lozek, ilosc_osob, id_typu_pokoju)
VALUES 
(1, 200, 1, 1, 4),
(2, 1900, 2, 4, 2),
(3, 3000, 4, 8, 3),
(4, 1000, 2, 2, 1);


--DODAWANIE DANYCH DO TABELKI KARY 
INSERT INTO kary (nazwa, kwota, opis)
VALUES 
('rozbicie szyby', 2000, NULL),
('Zgubienie klucza', 10000, NULL),
('porysowanie ścian', 100, NULL),
('zalanie łazienki', 500, NULL),
('zabranie ręcznika', 200, NULL);


-- DODWANIE DANYCH DO TABELKI USLUGI
INSERT INTO uslugi (nazwa, cena, opis)
VALUES 
('Basen', 1000, NULL),
('Sauna', 500, NULL),
('Aqua Park', 200, 'za godzinę'),
('Barek', 600, NULL);


--DODWANIE DANYCH DO TABELKI REZERWACJE 
INSERT INTO rezerwacje (id_klienta, id_pokoju, od_kiedy, do_kiedy, zameldowanie, wymeldowanie, czy_anulowana, kwota_do_zaplaty)
VALUES
(1, 2, GETDATE(), GETDATE() + 7, GETDATE(), NULL, 0, 1),
(2, 1, GETDATE() - 10, GETDATE() + 20, GETDATE() - 5, GETDATE() + 20, 0, 1),
(3, 4, GETDATE() -8, GETDATE() + 3, GETDATE() - 8, NULL, 0,1),
(3, 3, GETDATE(), GETDATE() +50, GETDATE(), NULL, 0, 1);


--DODAWANIE DANYCH DO TABELKI WYKUPIONE USLUGI 
INSERT INTO wykupione_uslugi (id_uslugi, id_rezerwacji, data_uslugi)
VALUES 
(1, 4, GETDATE()),
(2, 4, GETDATE()),
(3, 3, GETDATE()),
(4, 2, GETDATE());



---DODWANIE DANYCH DO TAELKI OTRZYAMEN KARY 
INSERT INTO otrzymane_kary (id_rezerwacji, id_kary, data_kary)
VALUES 
(4,1, GETDATE() - 3),
(3,2, GETDATE()),
(2,3, GETDATE()),
(2,4, GETDATE());


--- DODWANIE DANCYH DO TABELKI PLATNOSCI 
INSERT INTO platnosci (id_rezerwacji, kwota_do_zaplaty, status_platnosci, data_platnosci)
VALUES
(4,1, 'z', GETDATE()),
(3,1, 'z', GETDATE() - 2),
(2,1, 'n', GETDATE()),
(1,1, 'n', GETDATE() - 1),
(1,1, 'z', GETDATE());