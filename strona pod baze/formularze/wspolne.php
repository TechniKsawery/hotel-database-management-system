<?php
require_once __DIR__ . '/../config.php';

/** Zabezpiecza tekst wyświetlany w HTML. */
function h($tekst): string
{
    return htmlspecialchars((string) $tekst, ENT_QUOTES, 'UTF-8');
}

/** Wykonuje zapytanie z parametrami i zwraca wiersze. */
function pobierz(string $sql, array $parametry = []): array
{
    global $conn;
    $zapytanie = $conn->prepare($sql);
    $zapytanie->execute($parametry);
    return $zapytanie->fetchAll();
}

/** Zapisuje dane. Zwraca false, gdy baza je odrzuci (np. przez trigger). */
function zapisz(string $sql, array $parametry): bool
{
    global $conn;
    try {
        return $conn->prepare($sql)->execute($parametry);
    } catch (PDOException $e) {
        error_log('Błąd zapisu: ' . $e->getMessage());
        return false;
    }
}

/** Wartość z formularza bez zbędnych spacji; null, gdy pole jest puste. */
function pole(string $nazwa): ?string
{
    $wartosc = $_POST[$nazwa] ?? null;
    $wartosc = is_string($wartosc) ? trim($wartosc) : '';
    return $wartosc === '' ? null : $wartosc;
}

function komunikat(string $tekst, bool $ok): void
{
    echo '<h6 class="' . ($ok ? 'komunikat-ok' : 'komunikat-blad') . '">' . h($tekst) . '</h6>';
}

/** Lista rezerwacji do pola wyboru, wspólna dla usług i kar. */
function opcjeRezerwacji(): void
{
    $rezerwacje = pobierz("SELECT id_rezerwacji,
                                  k.imie + ' ' + k.nazwisko AS dane_klienta,
                                  CONVERT(varchar, r.od_kiedy, 105) AS rezerwacja_od,
                                  p.nr_pokoju
                             FROM klienci k
                             JOIN rezerwacje r ON k.id_klienta = r.id_klienta
                             JOIN pokoje p ON p.id_pokoju = r.id_pokoju
                            ORDER BY r.od_kiedy DESC");
    foreach ($rezerwacje as $r) {
        echo '<option value="' . h($r['id_rezerwacji']) . '">' . h($r['dane_klienta']) .
            '; rezerwacja od: ' . h($r['rezerwacja_od']) .
            '; pokój nr: ' . h($r['nr_pokoju']) . '</option>';
    }
}

function naglowek(string $tytul): void
{
    $menu = [
        'index.php' => 'Strona główna',
        'klient.php' => 'Dodaj/sprawdź klienta',
        'rezerwacje.php' => 'Dodaj/sprawdź rezerwacje',
        'uslugi.php' => 'Dodaj/sprawdź usługę',
        'kary.php' => 'Dodaj/sprawdź karę',
        '../index.php' => 'Podgląd tabel',
    ];
    ?>
<!DOCTYPE html>
<html lang="pl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= h($tytul) ?> | Ksawery hotel</title>
    <link rel="stylesheet" href="css/w3.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav class="w3-sidebar w3-red w3-large w3-padding">
        <div class="w3-container">
            <h3 class="w3-padding-32"><b>Aplikacja do obsługi hotelu<br>„Ksawery hotel”</b></h3>
        </div>
        <div class="w3-bar-block">
            <?php foreach ($menu as $adres => $nazwa): ?>
            <a href="<?= $adres ?>" class="w3-bar-item w3-button w3-hover-white"><?= $nazwa ?></a>
            <?php endforeach; ?>
        </div>
    </nav>
    <main class="tresc">
        <h2><?= h($tytul) ?></h2>
    <?php
}

function stopka(): void
{
    echo "    </main>\n</body>\n</html>\n";
}
