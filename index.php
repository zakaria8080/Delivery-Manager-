<?php

// ==============================
// 1. PHP ERRORS
// ==============================

ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);


// ==============================
// 2. DATABASE CONNECTION
// ==============================

$host = "localhost";
$user = "root";
$password = "";
$database = "delivery_service";

$conn = null;
$error = "";

try {

    $conn = new mysqli($host, $user, $password, $database);
    $conn->set_charset("utf8mb4");
} catch (mysqli_sql_exception $e) {

    $error = $e->getMessage();
}


// ==============================
// 3. GET COURIERS
// ==============================

$couriers = [];

if ($conn) {

    try {

        $sql = "SELECT * FROM couriers ORDER BY id DESC";

        $result = $conn->query($sql);

        while ($row = $result->fetch_assoc()) {
            $couriers[] = $row;
        }
    } catch (mysqli_sql_exception $e) {

        $error = $e->getMessage();
    }
}


// ==============================
// 4. ADD COURIER
// ==============================

if ($_SERVER["REQUEST_METHOD"] === "POST" && $conn) {

    $name = trim($_POST["name"] ?? "");
    $phone = trim($_POST["phone"] ?? "");
    $vehicle = trim($_POST["vehicle_type"] ?? "");
    $description = trim($_POST["description"] ?? "");

    if ($name && $phone && $vehicle && $description) {

        try {

            $sql = "INSERT INTO couriers (name, phone, vehicle_type, description)
                    VALUES (?, ?, ?, ?)";

            $stmt = $conn->prepare($sql);

            $stmt->bind_param("ssss", $name, $phone, $vehicle, $description);

            $stmt->execute();

            header("Location: index.php");
            exit;
        } catch (mysqli_sql_exception $e) {

            $error = $e->getMessage();
        }
    } else {

        $error = "Tous les champs sont obligatoires.";
    }
}

?>

<!DOCTYPE html>
<html lang="fr">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Delivery Service</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f3f4f6;
            color: #222;
            padding: 30px;
        }

        .container {
            max-width: 1100px;
            margin: auto;
        }

        header {
            background: #172554;
            color: white;
            padding: 25px;
            border-radius: 10px;
            margin-bottom: 25px;
        }

        header h1 {
            margin-bottom: 8px;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            margin-bottom: 25px;
            box-shadow: 0 2px 8px #00000010;
        }

        h2 {
            margin-bottom: 20px;
            color: #172554;
        }

        form {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }

        input,
        select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
        }

        button {
            background: #2563eb;
            color: white;
            border: none;
            padding: 12px;
            border-radius: 6px;
            cursor: pointer;
        }

        button:hover {
            background: #1d4ed8;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th,
        td {
            padding: 14px;
            border-bottom: 1px solid #eee;
            text-align: left;
        }

        th {
            background: #eff6ff;
            color: #172554;
        }

        .error {
            background: #fee2e2;
            color: #991b1b;
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 6px;
        }

        .empty {
            padding: 20px;
            text-align: center;
            color: #777;
        }

        @media(max-width: 650px) {
            body {
                padding: 12px;
            }

            form {
                grid-template-columns: 1fr;
            }

            .table-container {
                overflow-x: auto;
            }
        }
    </style>

</head>

<body>

    <div class="container">

        <header>
            <h1>Delivery Service</h1>
            <p>Gestion des livreurs</p>
        </header>


        <?php if ($error): ?>

            <div class="error">
                Erreur : <?= htmlspecialchars($error) ?>
            </div>

        <?php endif; ?>


        <section class="card">

            <h2>Ajouter un livreur</h2>

            <form method="POST" action="">

                <input
                    type="text"
                    name="name"
                    placeholder="Nom du livreur"
                    required>

                <input
                    type="text"
                    name="phone"
                    placeholder="Téléphone"
                    required>

                <select name="vehicle_type" required>

                    <option value="">Choisir un véhicule</option>
                    <option value="motorcycle">Moto</option>
                    <option value="car">Voiture</option>
                    <option value="bicycle">Vélo</option>

                </select>

                <input
                    type="text"
                    name="description"
                    placeholder="Description"
                    required>

                <button type="submit">
                    Ajouter le livreur
                </button>

            </form>

        </section>


        <section class="card">

            <h2>Liste des livreurs</h2>

            <div class="table-container">

                <table>

                    <thead>

                        <tr>
                            <th>ID</th>
                            <th>Nom</th>
                            <th>Téléphone</th>
                            <th>Véhicule</th>
                            <th>Description</th>
                        </tr>

                    </thead>

                    <tbody>

                        <?php if (count($couriers) > 0): ?>

                            <?php foreach ($couriers as $courier): ?>

                                <tr>

                                    <td>
                                        <?= htmlspecialchars((string)$courier["id"]) ?>
                                    </td>

                                    <td>
                                        <?= htmlspecialchars($courier["name"]) ?>
                                    </td>

                                    <td>
                                        <?= htmlspecialchars($courier["phone"]) ?>
                                    </td>

                                    <td>
                                        <?= htmlspecialchars($courier["vehicle_type"]) ?>
                                    </td>

                                    <td>
                                        <?= htmlspecialchars($courier["description"]) ?>
                                    </td>

                                </tr>

                            <?php endforeach; ?>

                        <?php else: ?>

                            <tr>
                                <td colspan="5" class="empty">
                                    Aucun livreur trouvé.
                                </td>
                            </tr>

                        <?php endif; ?>

                    </tbody>

                </table>

            </div>

        </section>

    </div>

</body>

</html>

<?php

if ($conn) {
    $conn->close();
}

?>
