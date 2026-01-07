<?php
$conn = new mysqli("localhost", "root", "", "blog_db");
if ($conn->connect_error) { die("Connection failed: " . $conn->connect_error); }

$current_page = basename($_SERVER['PHP_SELF']);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tech World</title>
    <link rel="icon" href="images/Logo.png" type="image/png">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="navbar">
    <a href="index.php" class="brand">Tech World</a>
    <a href="index.php" class="<?php echo ($current_page == 'index.php') ? 'active' : ''; ?>">Home</a>
    <a href="form.php" class="<?php echo ($current_page == 'form.php') ? 'active' : ''; ?>">Write Article</a>
    <a href="about.php" class="<?php echo ($current_page == 'about.php') ? 'active' : ''; ?>">About Us</a>
</div>

<div class="container">