<?php
require __DIR__ . '/wspolne.php';
naglowek('Dodaj karę');

$lista = pobierz("SELECT CONCAT(nazwa, ' (', kwota, ' zł)') AS dane, id_kary AS id FROM kary ORDER BY dane");
?>
<form action="kary.php" method="POST" id="dodaj_klienta">
    <span class="f_span">
        <label for="kara">Kara:</label>
        <select id="kara" name="kara">
            <?php foreach ($lista as $pozycja): ?>
            <option value="<?= h($pozycja['id']) ?>"><?= h($pozycja['dane']) ?></option>
            <?php endforeach; ?>
        </select>
    </span>
    <span class="f_span">
        <label for="rezerwacja">Rezerwacja:</label>
        <select id="rezerwacja" name="rezerwacja">
            <?php opcjeRezerwacji(); ?>
        </select>
    </span>
    <input type="submit" value="Dodaj karę">
</form>
<?php
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $kara = pole('kara');
    $rezerwacja = pole('rezerwacja');

    if ($kara === null || $rezerwacja === null) {
        komunikat('Pola muszą być uzupełnione!', false);
    } elseif (!zapisz('INSERT INTO otrzymane_kary (id_kary, id_rezerwacji, data_kary) VALUES (?, ?, GETDATE())', [$kara, $rezerwacja])) {
        komunikat('Nie udało się dodać nowej kary', false);
    } else {
        komunikat("Kara została poprawnie dodana do rezerwacji o id $rezerwacja w bazie danych!", true);

        $pozycje = pobierz("SELECT k.imie + ' ' + k.nazwisko AS dane_klienta,
                                   CONVERT(varchar, w.data_kary, 105) AS dnia, u.nazwa, u.kwota
                              FROM klienci k
                              JOIN rezerwacje r ON k.id_klienta = r.id_klienta
                              JOIN otrzymane_kary w ON w.id_rezerwacji = r.id_rezerwacji
                              JOIN kary u ON u.id_kary = w.id_kary
                             WHERE r.id_rezerwacji = ?
                             ORDER BY u.kwota DESC", [$rezerwacja]);
        ?>
<div id="lista_klientow">
    <h2>Lista kar w ramach rezerwacji o id <?= h($rezerwacja) ?></h2>
    <ol>
        <?php foreach ($pozycje as $p): ?>
        <li><?= h("{$p['dane_klienta']} (otrzymana dnia: {$p['dnia']}); nazwa - {$p['nazwa']} (kwota: " . (float) $p['kwota'] . ' zł)') ?></li>
        <?php endforeach; ?>
    </ol>
    <h6 class="komunikat-blad">SUMA KAR TO: <?= h(array_sum(array_column($pozycje, 'kwota'))) ?> zł</h6>
</div>
        <?php
    }
}
stopka();
