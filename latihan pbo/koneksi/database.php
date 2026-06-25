<?php
// koneksi/database.php

$host     = "localhost";
$username = "root";
$password = ""; // Kosongkan jika menggunakan bawaan Laragon/XAMPP
$database = "DB_SIMULASI_PBO_KELAS_NamaLengkap"; // Sesuaikan dengan nama database Anda

try {
    // Membuat koneksi database menggunakan PDO
    $db = new PDO("mysql:host=$host;dbname=$database;charset=utf8", $username, $password);
    
    // Mengatur atribut error mode PDO ke Exception untuk mempermudah debugging
    $db->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    // Menampilkan pesan jika koneksi gagal
    die("Koneksi basis data gagal: " . $e->getMessage());
}