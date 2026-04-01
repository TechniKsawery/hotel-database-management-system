<?php
// Dane do połączenia z bazą danych
$host = "localhost\\SQLEXPRESS";
$database = "baza_hotel"; // Nazwa Twojej bazy danych
$user = "twoj_uzytkownik";
$password = "twoje_haslo";

// Tworzenie połączenia
$dsn = "sqlsrv:Server=$host;Database=$database;TrustServerCertificate=1";

try {
    $conn = new PDO($dsn, $user, $password, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    ]);
} catch (PDOException $e) {
    die("Błąd połączenia z bazą danych: " . $e->getMessage());
}

// Sprawdzenie połączenia
// Połączenie jest walidowane przez wyjątek PDO w bloku try/catch.
?>
