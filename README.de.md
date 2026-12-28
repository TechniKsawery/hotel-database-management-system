# Hoteldatenbank: SQL Server und PHP-Panel

🇬🇧 [English](README.md) · 🇵🇱 [Polski](README.pl.md) · 🇩🇪 Deutsch

[![SQL](https://github.com/TechniKsawery/hotel-database-management-system/actions/workflows/sql.yml/badge.svg)](https://github.com/TechniKsawery/hotel-database-management-system/actions/workflows/sql.yml)

> ▶️ **[Live-Demo öffnen](https://techniksawery.github.io/hotel-database-management-system/)**
>
> Die Demo ist eine statische Kopie des Panels mit vollständig erfundenen Daten. Die vollständige Version (PHP und PDO) liest aus einer SQL-Server-Datenbank. Die Oberfläche ist auf Polnisch.

![Panel mit der Kundentabelle](docs/demo.png)

Eine relationale Hoteldatenbank mit einem PHP-Panel, das Tabellen anzeigt und neue Daten erfasst.

## Datenbank

- 9 Tabellen mit Schlüsseln und Constraints: Kunden, Zimmer, Reservierungen, Zahlungen, Leistungen, Strafgebühren und Wörterbuchtabellen
- **Prozeduren:** `DodajKlienta` legt einen Kunden an, `SumujOplaty` summiert seine Gebühren
- **Trigger:** lehnen eine PESEL (polnische Identifikationsnummer) ohne 11 Ziffern und Reservierungen für nicht vorhandene Zimmer ab
- **Sichten:** Reservierungen der Kunden und gebuchte Leistungen

![Entity-Relationship-Diagramm](Ksawery_hotel/Ksawery_hotel.drawio.png)

## Panel

- Ansicht von Kunden, Zimmertypen, Zimmern, Reservierungen, Leistungen, Strafgebühren und Zahlungen
- Formulare für neue Kunden, Reservierungen, Leistungen und Strafgebühren
- parametrisierte Abfragen und maskierte Ausgabe: SQL oder HTML in einem Feld bleibt einfacher Text

Alle Daten im Repository sind erfunden.

## Starten

Benötigt werden Microsoft SQL Server (Express genügt), PHP 8.2 oder neuer mit der Erweiterung `pdo_odbc` und der ODBC-Treiber von Microsoft für SQL Server.

1. Die Skripte aus `Ksawery_hotel/` in dieser Reihenfolge ausführen: `tworzenie_bazy.sql`, `inserty.sql`, `procedury.sql`, `triggery.sql`, `widoki.sql`. Die Dateien sind in UTF-8, daher in `sqlcmd` `-f 65001` angeben.
2. Die Verbindung in `strona pod baze/config.php` oder über die Variablen `DB_HOST`, `DB_NAME`, `DB_DRIVER`, `DB_USER` und `DB_PASSWORD` einstellen.
3. Das Panel starten und `http://localhost:8000` öffnen:

```bash
php -S localhost:8000 -t "strona pod baze"
```

Das Panel hat keine Anmeldung und sollte deshalb nur lokal laufen.

## Struktur

```text
Ksawery_hotel/     SQL-Skripte und Datenbankdiagramm
strona pod baze/   PHP-Panel; Formulare in formularze/
testy/             Test des Panels
demo/              statische Version für GitHub Pages
```

## Tests

Bei jeder Änderung startet die CI einen echten SQL Server, erstellt die Datenbank aus den Skripten und führt [`testy/test_panelu.sh`](testy/test_panelu.sh) aus. Der Test prüft Tabellenansicht, Formulare, Trigger sowie Versuche, SQL und HTML einzuschleusen.

## Autor

Ksawery Bloch, [@TechniKsawery](https://github.com/TechniKsawery)
