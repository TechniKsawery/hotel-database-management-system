# Hotel database: SQL Server and a PHP panel

🇬🇧 English · 🇵🇱 [Polski](README.pl.md) · 🇩🇪 [Deutsch](README.de.md)

[![SQL](https://github.com/TechniKsawery/hotel-database-management-system/actions/workflows/sql.yml/badge.svg)](https://github.com/TechniKsawery/hotel-database-management-system/actions/workflows/sql.yml)

> ▶️ **[Open the live demo](https://techniksawery.github.io/hotel-database-management-system/)**
>
> The demo is a static copy of the panel with entirely fictional data. The full version (PHP and PDO) reads from a SQL Server database. The interface is in Polish.

![Panel with the customer table](docs/demo.png)

A relational database for a hotel, with a PHP panel for viewing tables and adding data.

## Database

- 9 tables with keys and constraints: customers, rooms, reservations, payments, services, fines and dictionaries
- **Procedures:** `DodajKlienta` adds a customer, `SumujOplaty` adds up a customer's charges
- **Triggers:** reject a PESEL (Polish ID number) that does not have 11 digits and a reservation for a room that does not exist
- **Views:** customers' reservations and the services they bought

![Entity-relationship diagram](Ksawery_hotel/Ksawery_hotel.drawio.png)

## Panel

- a view of customers, room types, rooms, reservations, services, fines and payments
- forms for adding customers, reservations, services and fines
- queries with parameters and escaped output, so SQL or HTML typed into a field stays plain text

All data in the repository is made up.

## Running

You need Microsoft SQL Server (Express is enough), PHP 8.2 or newer with the `pdo_odbc` extension, and Microsoft's ODBC driver for SQL Server.

1. Run the scripts from `Ksawery_hotel/` in this order: `tworzenie_bazy.sql`, `inserty.sql`, `procedury.sql`, `triggery.sql`, `widoki.sql`. The files are in UTF-8, so add `-f 65001` in `sqlcmd`.
2. Set the connection in `strona pod baze/config.php` or with the variables `DB_HOST`, `DB_NAME`, `DB_DRIVER`, `DB_USER` and `DB_PASSWORD`.
3. Start the panel and open `http://localhost:8000`:

```bash
php -S localhost:8000 -t "strona pod baze"
```

The panel has no login, so run it only locally.

## Structure

```text
Ksawery_hotel/     SQL scripts and the database diagram
strona pod baze/   PHP panel; forms in formularze/
testy/             panel test
demo/              static version for GitHub Pages
```

## Tests

On every change CI starts a real SQL Server, creates the database from the scripts and runs [`testy/test_panelu.sh`](testy/test_panelu.sh). The test checks the table view, the forms, triggers, and attempts to inject SQL and HTML.

## Author

Ksawery Bloch, [@TechniKsawery](https://github.com/TechniKsawery)
