# Hotel DB SQL Project

Projekt portfolio: baza danych hotelu (MS SQL Server) + prosta strona PHP do podgladu danych.

## Co zawiera repo
- `Ksawery_hotel/tworzenie_bazy.sql` - tworzenie bazy, tabel, kluczy i ograniczen
- `Ksawery_hotel/inserty.sql` - dane testowe (zanonimizowane)
- `Ksawery_hotel/procedury.sql` - procedury skladowane
- `Ksawery_hotel/triggery.sql` - triggery
- `Ksawery_hotel/widoki.sql` - widoki
- `strona pod baze/` - prosty frontend PHP

## Bezpieczenstwo danych
- Dane klientow w seedach sa fikcyjne i zanonimizowane.
- Brak prawdziwych danych osobowych i prywatnych adresow e-mail.
- Konfiguracja bazy w `strona pod baze/config.php` korzysta z placeholderow.

## Wymagania
- Microsoft SQL Server
- PHP 8+
- Rozszerzenia `pdo_sqlsrv` i `sqlsrv` w PHP

## Jak uruchomic
1. Utworz baze i tabele skryptem:
   - uruchom `Ksawery_hotel/tworzenie_bazy.sql`
2. Zaladuj dane testowe:
   - uruchom `Ksawery_hotel/inserty.sql`
3. (Opcjonalnie) uruchom obiekty dodatkowe:
   - `Ksawery_hotel/procedury.sql`
   - `Ksawery_hotel/triggery.sql`
   - `Ksawery_hotel/widoki.sql`
4. Ustaw dane dostepowe i host SQL Server w `strona pod baze/config.php`.
5. Uruchom PHP i otworz `strona pod baze/index.php`.

## Uwaga
Kod strony jest celowo prosty (wersja edukacyjna/portfolio).
