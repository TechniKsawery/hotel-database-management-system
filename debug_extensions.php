<?php
echo "PHP Version: " . PHP_VERSION . "\n";
echo "Loaded extensions: " . implode(", ", get_loaded_extensions()) . "\n";
echo "PDO Drivers: " . implode(", ", PDO::getAvailableDrivers()) . "\n";
?>
