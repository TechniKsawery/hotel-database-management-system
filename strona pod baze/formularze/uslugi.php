<?php
require __DIR__ . '/wspolne.php';
naglowek('Dodaj usługę');

$lista = pobierz("SELECT CONCAT(nazwa, ' (', cena, ' zł)') AS dane, id_uslugi AS id FROM uslugi ORDER BY dane");
?>
<form action="uslugi.php" method="POST" id="dodaj_klienta">
    <span class="f_span">
        <label for="usluga">Usługa:</label>
        <select id="usluga" name="usluga">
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
    <input type="submit" value="Dodaj usługę">
</form>
<?php
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $usluga = pole('usluga');
    $rezerwacja = pole('rezerwacja');

    if ($usluga === null || $rezerwacja === null) {
        komunikat('Pola muszą być uzupełnione!', false);
    } elseif (!zapisz('INSERT INTO wykupione_uslugi (id_uslugi, id_rezerwacji, data_uslugi) VALUES (?, ?, GETDATE())', [$usluga, $rezerwacja])) {
        komunikat('Nie udało się dodać dodatkowej usługi', false);
    } else {
        komunikat("Usługa została poprawnie dodana do rezerwacji o id $rezerwacja w bazie danych!", true);

        $pozycje = pobierz("SELECT k.imie + ' ' + k.nazwisko AS dane_klienta,
                                   CONVERT(varchar, w.data_uslugi, 105) AS dnia, u.nazwa, u.cena
                              FROM klienci k
                              JOIN rezerwacje r ON k.id_klienta = r.id_klienta
                              JOIN wykupione_uslugi w ON w.id_rezerwacji = r.id_rezerwacji
                              JOIN uslugi u ON u.id_uslugi = w.id_uslugi
                             WHERE r.id_rezerwacji = ?
                             ORDER BY u.cena DESC", [$rezerwacja]);
        ?>
<div id="lista_klientow">
    <h2>Lista usług w ramach rezerwacji o id <?= h($rezerwacja) ?></h2>
    <ol>
        <?php foreach ($pozycje as $p): ?>
        <li><?= h("{$p['dane_klienta']} (wykupiona dnia: {$p['dnia']}); nazwa - {$p['nazwa']} (cena: " . (float) $p['cena'] . ' zł)') ?></li>
        <?php endforeach; ?>
    </ol>
    <h6 class="komunikat-blad">SUMA USŁUG TO: <?= h(array_sum(array_column($pozycje, 'cena'))) ?> zł</h6>
</div>
        <?php
    }
}
stopka();
