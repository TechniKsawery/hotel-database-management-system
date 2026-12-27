<?php
// Dane do połączenia z bazą danych
$host = "localhost\\SQLEXPRESS01";
$database = "baza_hotel"; // Nazwa Twojej bazy danych
$user = "";
$password = "";

// Tworzenie połączenia
$dsn = "odbc:Driver={ODBC Driver 17 for SQL Server};Server=$host;Database=$database;Trusted_Connection=yes;TrustServerCertificate=yes;";

try {
    $conn = new PDO($dsn, $user, $password, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    ]);
} catch (PDOException $e) {
    // Szczegóły (nazwa serwera, sterownik) trafiają tylko do logu, nie do przeglądarki.
    error_log("Błąd połączenia z bazą danych: " . $e->getMessage());
    http_response_code(503);
    die("Błąd połączenia z bazą danych.");
}

// Sprawdzenie połączenia
// Połączenie jest walidowane przez wyjątek PDO w bloku try/catch.
?>
