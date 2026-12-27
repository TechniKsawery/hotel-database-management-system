# Hotel DB SQL Project / Projekt bazy danych hotelu

[![SQL](https://github.com/TechniKsawery/hotel-database-management-system/actions/workflows/sql.yml/badge.svg)](https://github.com/TechniKsawery/hotel-database-management-system/actions/workflows/sql.yml)

> 🔗 **Live demo (panel z danymi przykładowymi):** https://techniksawery.github.io/hotel-database-management-system/
>
> Demo to statyczna kopia panelu z w pełni fikcyjnymi danymi. Wersja produkcyjna (PHP + PDO) czyta dane z bazy MS SQL Server.

---  
### English — Hotel DB SQL Project

Project portfolio: advanced hotel database (MS SQL Server) + modern PHP admin panel for data management.

What's included
- `Ksawery_hotel/tworzenie_bazy.sql` - complete database schema (tables, keys, constraints)
- `Ksawery_hotel/inserty.sql` - rich set of anonymized test data (seeds)
- `Ksawery_hotel/procedury.sql` - stored procedures (e.g., fee calculations)
- `Ksawery_hotel/triggery.sql` - database automation triggers
- `Ksawery_hotel/widoki.sql` - useful analytical views
- `strona pod baze/` - responsive PHP dashboard with single-page style navigation
- `strona pod baze/formularze/` - forms for adding customers, reservations, services and fines (prepared statements)
- `testy/test_panelu.sh` - automated test of the whole panel, run in CI against a real SQL Server

Dashboard features
- Table viewer: Customers, Rooms, Reservations, Payments, Services and Fines
- Sticky navigation for quick access to each data section
- Modern UI: polished, portfolio-ready design

Data safety
- Client data in seeds is fictional and fully anonymized
- No real personal data included
- Connection settings in `config.php` are prepared for easy local adaptation

Requirements
- Microsoft SQL Server (e.g., Express)
- PHP 8.2+
- `pdo_odbc` extension (or `sqlsrv`)
- Microsoft ODBC/SQLSRV drivers for PHP — download from Microsoft (not bundled in this repo)

How to run
1. Create the database and tables: `Ksawery_hotel/tworzenie_bazy.sql`  
2. Load test data: `Ksawery_hotel/inserty.sql`  
3. Run additional objects: `procedury.sql`, `triggery.sql`, `widoki.sql` (UTF-8 files; with `sqlcmd` add `-f 65001`)  
4. Configure connection in `strona pod baze/config.php` or with `DB_HOST`, `DB_NAME`, `DB_DRIVER`, `DB_USER`, `DB_PASSWORD`  
5. Start PHP server (e.g., `php -S localhost:8000`) and enjoy the preview!

Author
Ksawery Bloch — Project created for portfolio purposes.

---

### Polski — Projekt bazy danych hotelu (Hotel DB SQL Project)

Projekt portfolio: zaawansowana baza danych hotelu (MS SQL Server) + nowoczesny panel administracyjny PHP do zarządzania danymi.

Co zawiera repozytorium
- `Ksawery_hotel/tworzenie_bazy.sql` - kompletny schemat bazy (tabele, klucze, ograniczenia)
- `Ksawery_hotel/inserty.sql` - bogaty zestaw danych testowych (zanonimizowanych)
- `Ksawery_hotel/procedury.sql` - procedury składowane (np. sumowanie opłat)
- `Ksawery_hotel/triggery.sql` - automatyzacja bazy danych
- `Ksawery_hotel/widoki.sql` - przydatne widoki analityczne
- `strona pod baze/` - responsywny dashboard PHP z nawigacją w stylu single-page
- `strona pod baze/formularze/` - formularze dodawania klientów, rezerwacji, usług i kar (zapytania z parametrami)
- `testy/test_panelu.sh` - automatyczny test całego panelu, uruchamiany w CI na prawdziwym SQL Serverze

Funkcje dashboardu
- Podgląd wszystkich tabel: Klienci, Pokoje, Rezerwacje, Płatności, Usługi i Kary
- Sticky Navigation: szybki dostęp do każdej sekcji danych
- Modern UI: estetyczny, profesjonalny wygląd przygotowany pod portfolio

Bezpieczeństwo danych
- Dane klientów w seedach są całkowicie fikcyjne i zanonimizowane
- Brak prawdziwych danych osobowych
- Konfiguracja w `config.php` przygotowana do łatwej adaptacji lokalnej

Wymagania
- Microsoft SQL Server (np. Express)
- PHP 8.2+
- Rozszerzenie `pdo_odbc` (lub `sqlsrv`)
- Sterowniki Microsoft ODBC/SQLSRV dla PHP — pobierz ze stron Microsoftu (nie są dołączone do repo)

Jak uruchomić
1. Utwórz bazę i tabele skryptem: `Ksawery_hotel/tworzenie_bazy.sql`  
2. Załaduj dane testowe: `Ksawery_hotel/inserty.sql`  
3. Uruchom obiekty dodatkowe: `procedury.sql`, `triggery.sql`, `widoki.sql` (pliki w UTF-8; w `sqlcmd` dodaj `-f 65001`)  
4. Skonfiguruj połączenie w `strona pod baze/config.php` albo zmiennymi `DB_HOST`, `DB_NAME`, `DB_DRIVER`, `DB_USER`, `DB_PASSWORD`  
5. Uruchom serwer PHP (np. `php -S localhost:8000`) i ciesz się podglądem!

Autor
Ksawery Bloch — projekt stworzony na potrzeby portfolio.
