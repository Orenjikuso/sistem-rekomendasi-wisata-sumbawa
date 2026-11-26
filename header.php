<?php
require_once __DIR__ . '/koneksi.php';
$current_page = basename($_SERVER['PHP_SELF']);
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistem Rekomendasi Wisata Sumbawa Barat</title>
    <!-- Bootstrap 5 CDN Sesuai Standar Dosen -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        }
        .card {
            border: 1px solid #dee2e6;
            border-radius: 6px;
        }
        .card:hover {
            box-shadow: 0 2px 8px rgba(0,0,0,0.06);
        }
    </style>
</head>
<body>

<!-- Navbar Sederhana & Bersih -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.php">
            Sistem Rekomendasi Wisata KSB
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link <?= $current_page === 'index.php' ? 'active fw-bold' : '' ?>" href="index.php">
                        Daftar Wisata
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link <?= $current_page === 'evaluasi.php' ? 'active fw-bold' : '' ?>" href="evaluasi.php">
                        Evaluasi Presisi
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="pitch_deck.html" target="_blank">
                        Slide Pitch Deck
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link text-info" href="animasi_alur.html" target="_blank">
                        Animasi Alur Data
                    </a>
                </li>
            </ul>
            <span class="navbar-text text-light small">
                Metode: <strong>Content-Based Filtering (Cosine Similarity)</strong>
            </span>
        </div>
    </div>
</nav>
<div class="container">
