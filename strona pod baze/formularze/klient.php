<?php
require __DIR__ . '/wspolne.php';
naglowek('Dodaj klienta');
?>
<form action="klient.php" method="POST" id="dodaj_klienta">
    <span class="f_span"><label for="imie">Imię:</label> <input type="text" id="imie" name="imie" maxlength="30" required></span>
    <span class="f_span"><label for="nazwisko">Nazwisko:</label> <input type="text" id="nazwisko" name="nazwisko" maxlength="50" required></span>
    <span class="f_span">
        <label for="plec">Płeć:</label>
        <select id="plec" name="plec">
            <option value="M">mężczyzna</option>
            <option value="K">kobieta</option>
        </select>
    </span>
    <span class="f_span"><label for="pesel">PESEL:</label> <input type="text" id="pesel" name="pesel" maxlength="11" pattern="[0-9]{11}" title="11 cyfr" required></span>
    <span class="f_span"><label for="email">Email:</label> <input type="email" id="email" name="email"></span>
    <span class="f_span"><label for="nr_tel">Numer telefonu:</label> <input type="text" id="nr_tel" name="nr_tel" maxlength="9" pattern="[0-9]{9}" title="9 cyfr" required></span>
    <input type="submit" value="Dodaj klienta">
</form>
<?php
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $klient = [pole('imie'), pole('nazwisko'), pole('plec'), pole('pesel'), pole('nr_tel')];

    if (in_array(null, $klient, true)) {
        komunikat('Pola muszą być uzupełnione!', false);
    } else {
        [$imie, $nazwisko, $plec, $pesel, $nr_tel] = $klient;
        $ok = zapisz(
            'INSERT INTO klienci (imie, nazwisko, plec, pesel, email, nr_telefonu) VALUES (?, ?, ?, ?, ?, ?)',
            [$imie, $nazwisko, $plec, $pesel, pole('email'), $nr_tel]
        );
        komunikat($ok ? "Klient $imie $nazwisko dodany do bazy danych!" : 'Nie udało się dodać nowego klienta', $ok);
    }
}
?>
<div id="lista_klientow">
    <h2>Lista klientów</h2>
    <ol>
        <?php foreach (pobierz("SELECT CONCAT(imie, ' ', nazwisko) AS dane_klienta FROM klienci ORDER BY dane_klienta") as $k): ?>
        <li><?= h($k['dane_klienta']) ?></li>
        <?php endforeach; ?>
    </ol>
</div>
<?php stopka(); ?>
