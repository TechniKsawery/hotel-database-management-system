<!DOCTYPE html>
<html lang="pl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Baza Hotelowa</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <h1>System Rezerwacji Hotelowej</h1>
    </header>
    <nav>
        <ul>
            <li><a href="#klienci">Klienci</a></li>
            <li><a href="#typy_pokoi">Typy Pokoi</a></li>
            <li><a href="#pokoje">Pokoje</a></li>
            <li><a href="#rezerwacje">Rezerwacje</a></li>
            <li><a href="#uslugi">Usługi</a></li>
            <li><a href="#kary">Kary</a></li>
            <li><a href="#platnosci">Płatności</a></li>
            <li><a href="formularze/index.php">Formularze</a></li>
        </ul>
    </nav>
    <main>
        <section id="klienci">
            <h2>Tabela Klienci</h2>
            <?php include 'functions.php'; displayTable("klienci"); ?>
        </section>

        <section id="typy_pokoi">
            <h2>Typy Pokoi</h2>
            <?php displayTable("typy_pokoi"); ?>
        </section>

        <section id="pokoje">
            <h2>Pokoje</h2>
            <?php displayTable("pokoje"); ?>
        </section>

        <section id="rezerwacje">
            <h2>Rezerwacje</h2>
            <?php displayTable("rezerwacje"); ?>
        </section>

        <section id="uslugi">
            <h2>Usługi i Wykupione Usługi</h2>
            <h3>Dostępne usługi</h3>
            <?php displayTable("uslugi"); ?>
            <h3>Historia wykupionych usług</h3>
            <?php displayTable("wykupione_uslugi"); ?>
        </section>

        <section id="kary">
            <h2>Kary i Otrzymane Kary</h2>
            <h3>Definicje kar</h3>
            <?php displayTable("kary"); ?>
            <h3>Historia otrzymanych kar</h3>
            <?php displayTable("otrzymane_kary"); ?>
        </section>

        <section id="platnosci">
            <h2>Płatności</h2>
            <?php displayTable("platnosci"); ?>
        </section>
    </main>
    <footer>
        <p>© 2024 Baza Hotelowa. Wszelkie prawa zastrzeżone.</p>
    </footer>
</body>
</html>
