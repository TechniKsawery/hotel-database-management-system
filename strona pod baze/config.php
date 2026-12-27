<?php
// Dane do połączenia z bazą danych. Każdą wartość można nadpisać zmienną środowiskową.
$host = getenv('DB_HOST') ?: "localhost\\SQLEXPRESS01";
$database = getenv('DB_NAME') ?: "baza_hotel"; // Nazwa Twojej bazy danych
$driver = getenv('DB_DRIVER') ?: "ODBC Driver 17 for SQL Server";
$user = getenv('DB_USER') ?: "";
$password = getenv('DB_PASSWORD') ?: "";

// Tworzenie połączenia. Bez użytkownika działa uwierzytelnianie Windows.
$dsn = "odbc:Driver={{$driver}};Server=$host;Database=$database;TrustServerCertificate=yes;";
if ($user === "") {
    $dsn .= "Trusted_Connection=yes;";
}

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
