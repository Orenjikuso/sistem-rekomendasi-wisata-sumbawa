<?php
require_once __DIR__ . '/koneksi.php';

$id_wisata = isset($_GET['id']) ? intval($_GET['id']) : 1;

// 1. Ambil detail wisata yang sedang dipilih
$ambil = db_query("SELECT * FROM wisata WHERE id_wisata = ?", [$id_wisata]);
if (empty($ambil)) {
    header("Location: index.php");
    exit;
}
$detail_wisata = $ambil[0];

// 2. Ambil semua wisata lain (pembanding)
$wisata_lain = db_query("SELECT * FROM wisata WHERE id_wisata != ?", [$id_wisata]);

// 3. Hitung kemiripan Cosine Similarity dengan setiap tempat wisata lain
$hasil_rekomendasi = [];
$teks_a = $detail_wisata['nama_wisata'] . ' ' . $detail_wisata['kategori'] . ' ' . $detail_wisata['kata_kunci'] . ' ' . $detail_wisata['deskripsi_wisata'];

foreach ($wisata_lain as $tiap_wisata) {
    $teks_b = $tiap_wisata['nama_wisata'] . ' ' . $tiap_wisata['kategori'] . ' ' . $tiap_wisata['kata_kunci'] . ' ' . $tiap_wisata['deskripsi_wisata'];

    // Hitung kemiripan VSM Cosine Similarity
    $calc = kemiripan_cosine($teks_a, $teks_b, true);
    
    // Evaluasi presisi berdasarkan irisan kata kunci (Acuan Dosen)
    $eval_kw = evaluasi_presisi_keyword($detail_wisata['kata_kunci'], $tiap_wisata['kata_kunci'], 1);

    $tiap_wisata['skor'] = $calc['skor'];
    $tiap_wisata['persen'] = $calc['persen'];
    $tiap_wisata['kata_mirip'] = $calc['kata_mirip'];
    $tiap_wisata['jumlah_mirip'] = $calc['jumlah_mirip'];
    $tiap_wisata['dot_product'] = $calc['dot_product'];
    $tiap_wisata['mag_a'] = $calc['mag_a'];
    $tiap_wisata['mag_b'] = $calc['mag_b'];
    
    $tiap_wisata['is_presisi_kw'] = $eval_kw['is_presisi'];
    $tiap_wisata['jml_kw_cocok'] = $eval_kw['jumlah_cocok'];
    $tiap_wisata['irisan_kw'] = $eval_kw['irisan_keywords'];

    $hasil_rekomendasi[] = $tiap_wisata;
}

// 4. Urutkan dari skor tertinggi (Descending) Sesuai Rumus Dosen
usort($hasil_rekomendasi, fn($a, $b) => $b['skor'] <=> $a['skor']);

// Ambil 5 rekomendasi teratas (Top-5)
$top_rekomendasi = array_slice($hasil_rekomendasi, 0, 5);

include 'header.php';
?>

<div class="mb-3">
    <a href="index.php" class="text-decoration-none small text-muted">
        &larr; Kembali ke Daftar Wisata
    </a>
</div>

<!-- 1. Detail Tempat Wisata Terpilih (Sesuai Gaya Dosen) -->
<h5>Detail Tempat Wisata</h5>
<hr class="mt-1 mb-3">

<div class="card mb-4 border-primary">
    <div class="card-body">
        <div class="d-flex justify-content-between align-items-start mb-2">
            <h4 class="card-title text-primary fw-bold mb-0">
                <?= htmlspecialchars($detail_wisata['nama_wisata']) ?>
            </h4>
            <span class="badge bg-primary fs-6">
                <?= htmlspecialchars($detail_wisata['kategori']) ?>
            </span>
        </div>
        <p class="text-muted small mb-3">
            Kecamatan <strong><?= htmlspecialchars($detail_wisata['lokasi_kecamatan']) ?></strong>, Kabupaten <?= htmlspecialchars($detail_wisata['kabupaten']) ?> &bull; Tiket Masuk: <strong><?= htmlspecialchars($detail_wisata['harga_tiket']) ?></strong>
        </p>
        <p class="card-text text-secondary mb-3" style="line-height: 1.6;">
            <?= nl2br(htmlspecialchars($detail_wisata['deskripsi_wisata'])) ?>
        </p>
        <div class="p-2 bg-light border rounded small">
            <strong>Kata Kunci Acuan (Keywords):</strong> <?= htmlspecialchars($detail_wisata['kata_kunci']) ?>
        </div>
    </div>
</div>

<!-- 2. Hasil Rekomendasi Teratas (Sesuai Gaya Dosen dengan Skor & Presisi) -->
<div class="d-flex justify-content-between align-items-center mb-1">
    <h5 class="mb-0">Rekomendasi Tempat Wisata Serupa (Top-5):</h5>
    <span class="badge bg-success">Algoritma: Cosine Similarity</span>
</div>
<hr class="mt-1 mb-3">

<?php foreach ($top_rekomendasi as $key => $value): ?>
<div class="card mb-3">
    <div class="card-body">
        <div class="d-flex justify-content-between align-items-center mb-1">
            <h6 class="mb-0 fw-bold fs-5">
                <span class="badge bg-dark me-2">#<?= $key + 1 ?></span>
                <a href="detail.php?id=<?= $value['id_wisata'] ?>" class="text-decoration-none text-dark">
                    <?= htmlspecialchars($value['nama_wisata']) ?>
                </a>
            </h6>
            <span class="badge bg-success fs-6">
                Skor: <?= $value['skor'] ?> (<?= $value['persen'] ?>)
            </span>
        </div>
        
        <p class="text-muted small mb-2">
            Kec. <?= htmlspecialchars($value['lokasi_kecamatan']) ?> &bull; Kategori: <?= htmlspecialchars($value['kategori']) ?>
        </p>
        
        <p class="card-text text-secondary mb-2 small">
            <?= htmlspecialchars(substr($value['deskripsi_wisata'], 0, 180)) ?>...
        </p>

        <div class="p-2 bg-light border rounded small d-flex flex-wrap justify-content-between align-items-center gap-1">
            <div>
                <strong>Kata Kunci Beririsan:</strong>
                <?php if (!empty($value['irisan_kw'])): ?>
                    <span class="text-success fw-bold"><?= htmlspecialchars(implode(', ', $value['irisan_kw'])) ?></span>
                <?php else: ?>
                    <span class="text-muted">-</span>
                <?php endif; ?>
            </div>
            <div>
                <?php if ($value['is_presisi_kw']): ?>
                    <span class="badge bg-primary">✓ Presisi (Cocok <?= $value['jml_kw_cocok'] ?> Kw)</span>
                <?php else: ?>
                    <span class="badge bg-secondary">Tidak Beririsan</span>
                <?php endif; ?>
            </div>
        </div>
    </div>
</div>
<?php endforeach; ?>

<?php include 'footer.php'; ?>
