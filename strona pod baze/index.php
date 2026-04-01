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
        <!-- Nawigacja -->
    </nav>
    <main>
        <section id="klienci">
            <h2>Tabela Klienci</h2>
            <?php include 'functions.php'; displayTable("klienci"); ?>
        </section>
        <section id="typy_pokoi">
            <h2>Tabela Typy Pokoi</h2>
            <?php displayTable("typy_pokoi"); ?>
        </section>
        <!-- Kontynuuj dla pozostałych tabel -->
    </main>
    <footer>
        <p>© 2024 Baza Hotelowa. Wszelkie prawa zastrzeżone.</p>
    </footer>
</body>
</html>
