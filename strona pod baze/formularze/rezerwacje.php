<?php
require __DIR__ . '/wspolne.php';
naglowek('Dodaj rezerwację');

$klienci = pobierz("SELECT CONCAT(imie, ' ', nazwisko) AS dane_klienta, id_klienta FROM klienci ORDER BY dane_klienta");
$pokoje = pobierz('SELECT id_pokoju, nr_pokoju, cena, tp.nazwa AS typ_pokoju
                     FROM pokoje p
                     JOIN typy_pokoi tp ON p.id_typu_pokoju = tp.id_typu_pokoju
                    ORDER BY nr_pokoju');
?>
<form action="rezerwacje.php" method="POST" id="dodaj_klienta">
    <span class="f_span">
        <label for="r_klient">Klient:</label>
        <select id="r_klient" name="r_klient">
            <?php foreach ($klienci as $k): ?>
            <option value="<?= h($k['id_klienta']) ?>"><?= h($k['dane_klienta']) ?></option>
            <?php endforeach; ?>
        </select>
    </span>
    <span class="f_span">
        <label for="r_pokoj">Pokój:</label>
        <select id="r_pokoj" name="r_pokoj">
            <?php foreach ($pokoje as $p): ?>
            <option value="<?= h($p['id_pokoju']) ?>">nr: <?= h($p['nr_pokoju']) ?> - cena: <?= h((float) $p['cena']) ?> zł (<?= h($p['typ_pokoju']) ?>)</option>
            <?php endforeach; ?>
        </select>
    </span>
    <span class="f_span"><label for="data_r_od">Data rezerwacji od:</label> <input type="date" id="data_r_od" name="data_r_od" required></span>
    <span class="f_span"><label for="data_r_do">Data rezerwacji do:</label> <input type="date" id="data_r_do" name="data_r_do"></span>
    <span class="f_span"><label for="data_zameldowania">Data zameldowania:</label> <input type="date" id="data_zameldowania" name="data_zameldowania" required></span>
    <span class="f_span"><label for="data_wymeldowania">Data wymeldowania:</label> <input type="date" id="data_wymeldowania" name="data_wymeldowania"></span>
    <input type="submit" value="Dodaj rezerwację">
</form>
<?php
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $klient = pole('r_klient');
    $pokoj = pole('r_pokoj');
    $od = pole('data_r_od');
    $zameldowanie = pole('data_zameldowania');

    if (in_array(null, [$klient, $pokoj, $od, $zameldowanie], true)) {
        komunikat('Pola muszą być uzupełnione!', false);
    } else {
        $ok = zapisz(
            'INSERT INTO rezerwacje (id_klienta, id_pokoju, od_kiedy, do_kiedy, zameldowanie, wymeldowanie, czy_anulowana, kwota_do_zaplaty)
             VALUES (?, ?, ?, ?, ?, ?, 0, 1)',
            [$klient, $pokoj, $od, pole('data_r_do'), $zameldowanie, pole('data_wymeldowania')]
        );
        komunikat($ok ? "Rezerwacja dla klienta o id $klient dodana do bazy danych!" : 'Nie udało się dodać rezerwacji', $ok);
    }
}
?>
<div id="lista_klientow">
    <h2>Lista rezerwacji</h2>
    <ol>
        <?php
        $rezerwacje = pobierz('SELECT dane_klienta, CONVERT(varchar, rezerwacja_od, 105) AS rezerwacja_od,
                                      nr_pokoju, cena_pokoju, typ_pokoju
                                 FROM rezerwacje_klientow');
        foreach ($rezerwacje as $r): ?>
        <li><?= h("{$r['dane_klienta']} (rezerwacja dnia: {$r['rezerwacja_od']}); pokój - {$r['nr_pokoju']} (cena: {$r['cena_pokoju']}) - {$r['typ_pokoju']}") ?></li>
        <?php endforeach; ?>
    </ol>
</div>
<?php stopka(); ?>
