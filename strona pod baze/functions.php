<?php
require_once __DIR__ . '/config.php';

// Funkcja do wyświetlania tabeli
function displayTable($table) {
    global $conn;
    if (!preg_match('/^[a-zA-Z0-9_]+$/', $table)) {
        echo "Nieprawidłowa nazwa tabeli.";
        return;
    }

    try {
        $stmt = $conn->query("SELECT TOP 100 * FROM [$table]");
        $rows = $stmt->fetchAll();
    } catch (PDOException $e) {
        error_log("Błąd zapytania do tabeli $table: " . $e->getMessage());
        echo "Błąd zapytania.";
        return;
    }

    if (count($rows) > 0) {
        echo "<table>";
        echo "<tr>";
        foreach (array_keys($rows[0]) as $columnName) {
            echo "<th>" . htmlspecialchars($columnName) . "</th>";
        }
        echo "</tr>";

        foreach ($rows as $row) {
            echo "<tr>";
            foreach ($row as $value) {
                echo "<td>" . htmlspecialchars((string)$value) . "</td>";
            }
            echo "</tr>";
        }
        echo "</table>";
    } else {
        echo "Brak danych do wyświetlenia.";
    }
}
?>
