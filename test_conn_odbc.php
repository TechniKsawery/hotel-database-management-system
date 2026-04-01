<?php
$host = "localhost\\SQLEXPRESS01";
$database = "baza_hotel";
$dsn = "odbc:Driver={ODBC Driver 17 for SQL Server};Server=$host;Database=$database;Trusted_Connection=yes;TrustServerCertificate=yes;";

try {
    $conn = new PDO($dsn, "", "");
    echo "Connected successfully to $database\n";
    $stmt = $conn->query("SELECT TOP 1 * FROM klienci");
    $row = $stmt->fetch(PDO::FETCH_ASSOC);
    print_r($row);
} catch (PDOException $e) {
    echo "Connection failed: " . $e->getMessage() . "\n";
}
?>
