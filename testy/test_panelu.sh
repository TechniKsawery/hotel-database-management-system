#!/usr/bin/env bash
# Sprawdza panel PHP na działającej bazie: podgląd tabel oraz formularze.
# Wymaga świeżo utworzonej bazy (dodaje klientów z konkretnymi numerami PESEL).
# Połączenie: zmienne DB_HOST, DB_DRIVER, DB_USER, DB_PASSWORD (patrz "strona pod baze/config.php").
set -euo pipefail
cd "$(dirname "$0")/../strona pod baze"

ADRES="127.0.0.1:${PORT:-8765}"
LOG=$(mktemp)
php -S "$ADRES" >"$LOG" 2>&1 &
SERWER=$!
trap 'kill $SERWER 2>/dev/null; rm -f "$LOG"' EXIT
for _ in $(seq 1 20); do curl -s -o /dev/null "http://$ADRES/style.css" && break; sleep 0.2; done

BLEDY=0
sprawdz() { # opis, oczekiwany tekst, strona, dane formularza...
    local opis=$1 tekst=$2 strona=$3; shift 3
    local pola=(); for p in "$@"; do pola+=(--data-urlencode "$p"); done
    local odpowiedz; odpowiedz=$(curl -s "http://$ADRES/$strona" "${pola[@]}")
    if [[ $odpowiedz == *"$tekst"* ]]; then
        echo "OK    $opis"
    else
        echo "BŁĄD  $opis (brak: $tekst)"; BLEDY=1
    fi
}

sprawdz "podgląd tabel pokazuje klientów" "nr_telefonu" index.php
sprawdz "menu formularzy" "Dodaj/sprawdź rezerwacje" formularze/index.php
sprawdz "nowy klient" "Klient Anna O&#039;Testowa dodany do bazy danych!" formularze/klient.php \
    imie=Anna "nazwisko=O'Testowa" plec=K pesel=90010112345 email=anna@example.com nr_tel=600100200
sprawdz "klient jest na liście" "Anna O&#039;Testowa" formularze/klient.php
sprawdz "za krótki PESEL odrzuca trigger" "Nie udało się dodać nowego klienta" formularze/klient.php \
    imie=Jan nazwisko=Zly plec=M pesel=123 nr_tel=600100200
sprawdz "puste pola" "Pola muszą być uzupełnione!" formularze/klient.php imie=Jan
sprawdz "SQL w polu zostaje zwykłym tekstem" "Robert&#039;);DROP TABLE kary;--" formularze/klient.php \
    "imie=Robert');DROP TABLE kary;--" nazwisko=Test plec=M pesel=90010112346 nr_tel=600100200
sprawdz "HTML w polu jest zabezpieczony" "&lt;b&gt;X&lt;/b&gt;" formularze/klient.php \
    "imie=<b>X</b>" nazwisko=Test plec=M pesel=90010112347 nr_tel=600100200
sprawdz "nowa rezerwacja" "Rezerwacja dla klienta o id 1 dodana" formularze/rezerwacje.php \
    r_klient=1 r_pokoj=1 data_r_od=2031-03-01 data_r_do=2031-03-05 data_zameldowania=2031-03-01
sprawdz "rezerwacja jest na liście" "01-03-2031" formularze/rezerwacje.php
sprawdz "nieistniejący pokój odrzuca trigger" "Nie udało się dodać rezerwacji" formularze/rezerwacje.php \
    r_klient=1 r_pokoj=9999 data_r_od=2031-03-01 data_zameldowania=2031-03-01
sprawdz "nowa usługa i suma" "SUMA USŁUG TO:" formularze/uslugi.php usluga=1 rezerwacja=1
sprawdz "nowa kara i suma" "SUMA KAR TO:" formularze/kary.php kara=1 rezerwacja=1
sprawdz "błędna kara" "Nie udało się dodać nowej kary" formularze/kary.php kara=9999 rezerwacja=1

# Tylko komunikaty z plików projektu; ostrzeżenia konfiguracji samego PHP ("in Unknown") pomijamy.
if grep -E "PHP (Warning|Fatal|Notice|Deprecated)" "$LOG" | grep -F " in $PWD/"; then echo "BŁĄD  ostrzeżenia PHP"; BLEDY=1; fi
exit $BLEDY
