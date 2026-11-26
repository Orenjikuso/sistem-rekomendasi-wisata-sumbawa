<?php
/**
 * Sistem Rekomendasi Pariwisata Kabupaten Sumbawa Barat & Sumbawa (NTB)
 * Model Sintaks Sesuai Ajaran Dosen (Content-Based Filtering & Cosine Similarity)
 * Fitur Tambahan: Atribut Keyword Diperluas Sebagai Acuan Presisi Rekomendasi
 */

$host = "localhost";
$user = "root";
$pass = "";
$db   = "rec_wisata_sumbawa";

$driver = "mysql";
$koneksi = null;
$sqlite_path = __DIR__ . '/rec_wisata.sqlite';

try {
    mysqli_report(MYSQLI_REPORT_OFF);
    $koneksi = @new mysqli($host, $user, $pass, $db);
    if ($koneksi->connect_error) {
        $driver = "sqlite";
    } else {
        $check = @$koneksi->query("SHOW TABLES LIKE 'wisata'");
        if (!$check || $check->num_rows == 0) {
            $driver = "sqlite";
        }
    }
} catch (Exception $e) {
    $driver = "sqlite";
}

if ($driver === "sqlite") {
    $pdo = new PDO("sqlite:" . $sqlite_path);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    inisialisasi_sqlite_wisata_jika_belum_ada($pdo);
}

/**
 * Helper Query Database Eksekusi
 */
function db_query($sql, $params = []) {
    global $koneksi, $driver, $pdo;
    if ($driver === "mysql" && $koneksi) {
        if (empty($params)) {
            $res = $koneksi->query($sql);
            $rows = [];
            if ($res) {
                while ($r = $res->fetch_assoc()) {
                    $rows[] = $r;
                }
            }
            return $rows;
        } else {
            $stmt = $koneksi->prepare($sql);
            if ($stmt) {
                $types = str_repeat("s", count($params));
                $stmt->bind_param($types, ...$params);
                $stmt->execute();
                $res = $stmt->get_result();
                $rows = [];
                while ($r = $res->fetch_assoc()) {
                    $rows[] = $r;
                }
                return $rows;
            }
        }
    } else {
        $stmt = $pdo->prepare($sql);
        $stmt->execute($params);
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
    return [];
}

/**
 * Daftar Stopwords Bahasa Indonesia & Kata Umum Pariwisata
 */
function get_stopwords() {
    return [
        'dan', 'yang', 'untuk', 'dengan', 'ini', 'itu', 'atau', 'adalah', 'ke', 'di', 'dari',
        'secara', 'dapat', 'pada', 'oleh', 'bisa', 'cocok', 'serta', 'namun', 'sehingga', 'proses',
        'wisata', 'objek', 'destinasi', 'tempat', 'kawasan', 'lokasi', 'memiliki', 'merupakan',
        'sangat', 'terdapat', 'menjadi', 'dijadikan', 'para', 'bagi', 'sebuah', 'satu', 'dua',
        'juga', 'akan', 'lebih', 'banyak', 'beberapa', 'dalam', 'seperti', 'antara'
    ];
}

/**
 * Perhitungan Cosine Similarity Berbasis Vector Space Model (Term Frequency) Sebenarnya
 * Sesuai Standar Akademik Sistem Rekomendasi:
 * 1. Case Folding
 * 2. Pembersihan Tanda Baca
 * 3. Tokenisasi
 * 4. Stopwords Removal
 * 5. Term Frequency
 * 6. Global Vocabulary
 * 7. Dot Product (Σ A_i * B_i)
 * 8. Euclidean Magnitude (√Σ A_i² * √Σ B_i²)
 * 9. Cosine Score = Dot Product / (Mag_A * Mag_B)
 */
function kemiripan_cosine($teks_a, $teks_b, $use_stopwords = true) {
    // 1. Case Folding
    $teks_a = strtolower($teks_a);
    $teks_b = strtolower($teks_b);

    // 2. Pembersihan Karakter & Tanda Baca
    $teks_a = preg_replace('/[^\p{L}\p{N}\s]/u', ' ', $teks_a);
    $teks_b = preg_replace('/[^\p{L}\p{N}\s]/u', ' ', $teks_b);

    // 3. Tokenisasi
    $pecah_a = array_values(array_filter(preg_split('/\s+/', $teks_a)));
    $pecah_b = array_values(array_filter(preg_split('/\s+/', $teks_b)));

    // 4. Stopwords Removal
    if ($use_stopwords) {
        $stopwords = get_stopwords();
        $pecah_a = array_values(array_diff($pecah_a, $stopwords));
        $pecah_b = array_values(array_diff($pecah_b, $stopwords));
    }

    if (empty($pecah_a) || empty($pecah_b)) {
        return [
            'skor' => 0.0,
            'persen' => '0.0%',
            'kata_mirip' => [],
            'jumlah_mirip' => 0,
            'dot_product' => 0,
            'mag_a' => 0.0,
            'mag_b' => 0.0
        ];
    }

    // 5. Term Frequency (Frekuensi Kemunculan Kata)
    $freq_a = array_count_values($pecah_a);
    $freq_b = array_count_values($pecah_b);

    // 6. Pembentukan Kosakata Gabungan (Global Vocabulary dari Dokumen A & B)
    $vocab = array_unique(array_merge(array_keys($freq_a), array_keys($freq_b)));

    // 7. Perhitungan Dot Product (Σ A_i * B_i) dan Ekstraksi Kata Mirip
    $dot_product = 0;
    $kata_mirip = [];
    foreach ($vocab as $kata) {
        $bobot_a = isset($freq_a[$kata]) ? $freq_a[$kata] : 0;
        $bobot_b = isset($freq_b[$kata]) ? $freq_b[$kata] : 0;
        $dot_product += ($bobot_a * $bobot_b);
        if ($bobot_a > 0 && $bobot_b > 0) {
            $kata_mirip[] = $kata;
        }
    }

    // 8. Perhitungan Euclidean Magnitude (Panjang Vektor)
    $sum_sq_a = 0;
    foreach ($freq_a as $kata => $count) {
        $sum_sq_a += ($count * $count);
    }
    $mag_a = sqrt($sum_sq_a);

    $sum_sq_b = 0;
    foreach ($freq_b as $kata => $count) {
        $sum_sq_b += ($count * $count);
    }
    $mag_b = sqrt($sum_sq_b);

    // 9. Nilai Cosine Similarity Akhir
    $kemiripan = ($mag_a * $mag_b > 0) ? ($dot_product / ($mag_a * $mag_b)) : 0.0;

    return [
        'skor' => round($kemiripan, 4),
        'persen' => round($kemiripan * 100, 1) . '%',
        'kata_mirip' => $kata_mirip,
        'jumlah_mirip' => count($kata_mirip),
        'dot_product' => $dot_product,
        'mag_a' => round($mag_a, 4),
        'mag_b' => round($mag_b, 4)
    ];
}

/**
 * PENGUJIAN PRESISI BERDASARKAN ACUAN KEYWORD (Saran & Materi Dosen)
 * Menentukan apakah item B presisi/relevan terhadap item A berdasarkan irisan atribut kata_kunci
 */
function evaluasi_presisi_keyword($kata_kunci_a, $kata_kunci_b, $min_overlap = 1) {
    // Normalisasi array keywords
    $arr_a = array_map('trim', explode(',', strtolower($kata_kunci_a)));
    $arr_b = array_map('trim', explode(',', strtolower($kata_kunci_b)));

    $arr_a = array_filter($arr_a);
    $arr_b = array_filter($arr_b);

    // Cari irisan kata kunci persis
    $irisan = array_values(array_intersect($arr_a, $arr_b));
    $jumlah_cocok = count($irisan);

    // Kriteria Presisi: Relevan jika minimal ada $min_overlap keyword yang beririsan
    $is_presisi = ($jumlah_cocok >= $min_overlap);

    // Skor kecocokan Jaccard antar keyword
    $union = array_unique(array_merge($arr_a, $arr_b));
    $jaccard = count($union) > 0 ? (count($irisan) / count($union)) : 0;

    return [
        'is_presisi' => $is_presisi,
        'jumlah_cocok' => $jumlah_cocok,
        'irisan_keywords' => $irisan,
        'jaccard_score' => round($jaccard, 4)
    ];
}

/**
 * Inisialisasi SQLite Otomatis
 */
function inisialisasi_sqlite_wisata_jika_belum_ada($pdo) {
    $cek = $pdo->query("SELECT count(*) as cnt FROM sqlite_master WHERE type='table' AND name='wisata'")->fetch();
    if (!$cek || $cek['cnt'] == 0) {
        $sql_file = __DIR__ . '/database_wisata.sql';
        if (file_exists($sql_file)) {
            $sql_content = file_get_contents($sql_file);
            $pdo->exec("CREATE TABLE IF NOT EXISTS wisata (
                id_wisata INTEGER PRIMARY KEY AUTOINCREMENT,
                nama_wisata TEXT NOT NULL,
                lokasi_kecamatan TEXT NOT NULL,
                kabupaten TEXT NOT NULL,
                kategori TEXT NOT NULL,
                harga_tiket TEXT NOT NULL,
                fasilitas TEXT NOT NULL,
                kata_kunci TEXT NOT NULL,
                foto_url TEXT NOT NULL,
                deskripsi_wisata TEXT NOT NULL
            );");

            preg_match_all("/\(([0-9]+),\s*'([^']*)',\s*'([^']*)',\s*'([^']*)',\s*'([^']*)',\s*'([^']*)',\s*'([^']*)',\s*'([^']*)',\s*'([^']*)',\s*'([^']*)'\)/s", $sql_content, $matches, PREG_SET_ORDER);
            
            $stmt = $pdo->prepare("INSERT INTO wisata (id_wisata, nama_wisata, lokasi_kecamatan, kabupaten, kategori, harga_tiket, fasilitas, kata_kunci, foto_url, deskripsi_wisata) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
            foreach ($matches as $m) {
                $stmt->execute([$m[1], $m[2], $m[3], $m[4], $m[5], $m[6], $m[7], $m[8], $m[9], $m[10]]);
            }
        }
    }
}
?>
