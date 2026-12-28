# Baza danych hotelu: SQL Server i panel PHP

🇬🇧 [English](README.md) · 🇵🇱 Polski · 🇩🇪 [Deutsch](README.de.md)

[![SQL](https://github.com/TechniKsawery/hotel-database-management-system/actions/workflows/sql.yml/badge.svg)](https://github.com/TechniKsawery/hotel-database-management-system/actions/workflows/sql.yml)

> ▶️ **[Otwórz demo na żywo](https://techniksawery.github.io/hotel-database-management-system/)**
>
> Demo to statyczna kopia panelu z w pełni fikcyjnymi danymi. Pełna wersja (PHP i PDO) czyta dane z bazy SQL Server.

![Panel z tabelą klientów](docs/demo.png)

Relacyjna baza danych hotelu z panelem PHP do podglądu tabel i dodawania danych.

## Baza danych

- 9 tabel z kluczami i ograniczeniami: klienci, pokoje, rezerwacje, płatności, usługi, kary i słowniki
- **Procedury:** `DodajKlienta` dodaje klienta, `SumujOplaty` sumuje jego opłaty
- **Triggery:** odrzucają PESEL, który nie ma 11 cyfr, oraz rezerwację nieistniejącego pokoju
- **Widoki:** rezerwacje klientów i wykupione przez nich usługi

![Diagram związków encji](Ksawery_hotel/Ksawery_hotel.drawio.png)

## Panel

- podgląd klientów, typów pokoi, pokoi, rezerwacji, usług, kar i płatności
- formularze dodawania klientów, rezerwacji, usług i kar
- zapytania z parametrami i zabezpieczone wyświetlanie, więc SQL lub HTML wpisany w pole zostaje zwykłym tekstem

Wszystkie dane w repozytorium są zmyślone.

## Uruchomienie

Potrzebne są: Microsoft SQL Server (wystarczy Express), PHP 8.2 lub nowszy z rozszerzeniem `pdo_odbc` oraz sterownik ODBC Microsoftu dla SQL Servera.

1. Uruchom skrypty z `Ksawery_hotel/` w tej kolejności: `tworzenie_bazy.sql`, `inserty.sql`, `procedury.sql`, `triggery.sql`, `widoki.sql`. Pliki są w UTF-8, więc w `sqlcmd` dodaj `-f 65001`.
2. Ustaw połączenie w `strona pod baze/config.php` albo zmiennymi `DB_HOST`, `DB_NAME`, `DB_DRIVER`, `DB_USER` i `DB_PASSWORD`.
3. Uruchom panel i otwórz `http://localhost:8000`:

```bash
php -S localhost:8000 -t "strona pod baze"
```

Panel nie ma logowania, więc uruchamiaj go tylko lokalnie.

## Struktura

```text
Ksawery_hotel/     skrypty SQL i diagram bazy
strona pod baze/   panel PHP; formularze w formularze/
testy/             test panelu
demo/              statyczna wersja na GitHub Pages
```

## Testy

Przy każdej zmianie CI uruchamia prawdziwy SQL Server, tworzy bazę ze skryptów i wykonuje [`testy/test_panelu.sh`](testy/test_panelu.sh). Test sprawdza podgląd tabel, formularze, triggery oraz próby wstrzyknięcia SQL i HTML.

## Autor

Ksawery Bloch, [@TechniKsawery](https://github.com/TechniKsawery)
