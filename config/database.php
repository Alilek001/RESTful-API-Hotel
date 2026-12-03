<?php
// Conexión a la base de datos con PDO.
// En local (XAMPP) usa MariaDB. En la demo publicada (Docker / Render) se define
// la variable de entorno DB_SQLITE con la ruta de un archivo SQLite.
function conectar() {
    $sqlite = getenv('DB_SQLITE');

    try {
        if ($sqlite) {
            $pdo = new PDO("sqlite:$sqlite");
        } else {
            $host = 'localhost';
            $db   = 'hotel_api';
            $user = 'root';
            $pass = '';
            $pdo = new PDO("mysql:host=$host;dbname=$db;charset=utf8mb4", $user, $pass);
        }
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        return $pdo;
    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => 'Error de conexión: ' . $e->getMessage()]);
        exit;
    }
}
