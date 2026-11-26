<?php
require_once __DIR__ . '/koneksi.php';

$keyword = isset($_GET['q']) ? trim($_GET['q']) : '';
$kategori = isset($_GET['kategori']) ? trim($_GET['kategori']) : '';

$sql = "SELECT * FROM wisata WHERE 1=1";
$params = [];

if (!empty($keyword)) {
    $sql .= " AND (nama_wisata LIKE ? OR deskripsi_wisata LIKE ? OR kata_kunci LIKE ? OR lokasi_kecamatan LIKE ?)";
    $term = "%" . $keyword . "%";
    $params = array_merge($params, [$term, $term, $term, $term]);
}

if (!empty($kategori)) {
    $sql .= " AND kategori = ?";
    $params[] = $kategori;
}

$sql .= " ORDER BY id_wisata ASC";
$wisata_list = db_query($sql, $params);

// Daftar kategori untuk filter
$kategori_opt = db_query("SELECT DISTINCT kategori FROM wisata ORDER BY kategori ASC");

include 'header.php';
?>

<!-- Form Pencarian Sederhana -->
<div class="row g-2 mb-3">
    <div class="col-md-8">
        <form action="index.php" method="GET" class="d-flex gap-2">
            <input type="text" name="q" value="<?= htmlspecialchars($keyword) ?>" 
                   class="form-control" placeholder="Cari nama wisata, kecamatan, atau kata kunci...">
            <select name="kategori" class="form-select w-auto">
                <option value="">Semua Kategori</option>
                <?php foreach ($kategori_opt as $k): ?>
                    <option value="<?= htmlspecialchars($k['kategori']) ?>" <?= $kategori === $k['kategori'] ? 'selected' : '' ?>>
                        <?= htmlspecialchars($k['kategori']) ?>
                    </option>
                <?php endforeach; ?>
            </select>
            <button type="submit" class="btn btn-primary px-4">Cari</button>
            <?php if (!empty($keyword) || !empty($kategori)): ?>
                <a href="index.php" class="btn btn-outline-secondary">Reset</a>
            <?php endif; ?>
        </form>
    </div>
</div>

<div class="d-flex justify-content-between align-items-center mb-2">
    <h5 class="mb-0">Daftar Destinasi Wisata Sumbawa Barat</h5>
    <span class="badge bg-secondary"><?= count($wisata_list) ?> Destinasi</span>
</div>
<hr class="mt-2 mb-3">

<?php if (empty($wisata_list)): ?>
    <div class="alert alert-warning">
        Tidak ditemukan tempat wisata dengan kata kunci tersebut. <a href="index.php">Lihat semua wisata</a>.
    </div>
<?php endif; ?>

<!-- Loop Kartu Wisata Sesuai Model Dosen (Card mb-3) -->
<?php foreach ($wisata_list as $value): ?>
<div class="card mb-3">
    <div class="card-body">
        <div class="d-flex justify-content-between align-items-start mb-1">
            <h6 class="mb-0 fw-bold fs-5">
                <a href="detail.php?id=<?= $value['id_wisata'] ?>" class="text-decoration-none text-dark">
                    <?= htmlspecialchars($value['nama_wisata']) ?>
                </a>
            </h6>
            <span class="badge bg-primary">
                <?= htmlspecialchars($value['kategori']) ?>
            </span>
        </div>
        <p class="text-muted small mb-2">
            Kecamatan <strong><?= htmlspecialchars($value['lokasi_kecamatan']) ?></strong>, Kabupaten <?= htmlspecialchars($value['kabupaten']) ?> &bull; Tiket: <?= htmlspecialchars($value['harga_tiket']) ?>
        </p>
        <p class="mb-2 text-secondary">
            <?= htmlspecialchars(substr($value['deskripsi_wisata'], 0, 220)) ?>...
        </p>
        <div class="small text-muted border-top pt-2 mt-2">
            <strong>Kata Kunci:</strong> <?= htmlspecialchars($value['kata_kunci']) ?>
        </div>
    </div>
</div>
<?php endforeach; ?>

<?php include 'footer.php'; ?>
