# Hotel DB SQL Project

Projekt portfolio: zaawansowana baza danych hotelu (MS SQL Server) + nowoczesny panel administracyjny PHP do zarządzania danymi.

## Co zawiera repo
- `Ksawery_hotel/tworzenie_bazy.sql` - kompletny schemat bazy (tabele, klucze, ograniczenia)
- `Ksawery_hotel/inserty.sql` - bogaty zestaw danych testowych (zanonimizowanych)
- `Ksawery_hotel/procedury.sql` - procedury składowane (np. sumowanie opłat)
- `Ksawery_hotel/triggery.sql` - automatyzacja bazy danych
- `Ksawery_hotel/widoki.sql` - przydatne widoki analityczne
- `strona pod baze/` - responsywny dashboard PHP z nawigacją typu "single-page"

## Funkcje Dashboardu
- **Podgląd wszystkich tabel**: Klienci, Pokoje, Rezerwacje, Płatności, Usługi i Kary.
- **Sticky Navigation**: Szybki dostęp do każdej sekcji danych.
- **Modern UI**: Estetyczny, profesjonalny wygląd przygotowany pod portfolio.

## Bezpieczeństwo danych
- Dane klientów w seedach są całkowicie fikcyjne i zanonimizowane.
- Brak prawdziwych danych osobowych.
- Konfiguracja w `config.php` jest przygotowana do łatwej adaptacji lokalnej.

## Wymagania
- Microsoft SQL Server (np. Express)
- PHP 8.2+
- Rozszerzenie `pdo_odbc` (lub `sqlsrv`)

## Jak uruchomić
1. Utwórz bazę i tabele skryptem: `Ksawery_hotel/tworzenie_bazy.sql`
2. Załaduj dane testowe: `Ksawery_hotel/inserty.sql`
3. Uruchom obiekty dodatkowe: `procedury.sql`, `triggery.sql`, `widoki.sql`
4. Skonfiguruj połączenie w `strona pod baze/config.php`.
5. Uruchom serwer PHP (np. `php -S localhost:8000`) i ciesz się podglądem!

## Autor
Ksawery Bloch - Projekt stworzony na potrzeby portfolio.
