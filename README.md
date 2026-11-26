# Sistem Rekomendasi Destinasi Pariwisata Kabupaten Sumbawa Barat

Aplikasi web Sistem Rekomendasi Destinasi Pariwisata Kabupaten Sumbawa Barat (KSB) menggunakan metode **Content-Based Filtering** dengan algoritma **Vector Space Model (VSM)** dan pembobotan **Cosine Similarity**.

Dibuat untuk memenuhi tugas **Ujian Tengah Semester (UTS) - Mata Kuliah Sistem Rekomendasi (SI055)**.

---

### Profil Mahasiswa
* **Nama :** Muhammad Adam Siswantoro
* **NIM  :** 24.12.3281
* **Program Studi :** S1 Sistem Informasi
* **Fakultas      :** Fakultas Ilmu Komputer
* **Institusi     :** Universitas AMIKOM Yogyakarta
* **Tahun         :** 2026/2027

---

### Fitur Utama Sistem
1. **Katalog 34 Objek Wisata Riil:** Mencakup wisata pantai, selancar (*surfing*), air terjun alami, savana pulau, dan bukit di Kabupaten Sumbawa Barat dan sekitarnya.
2. **Perhitungan Otomatis Cosine Similarity:**
   * *Case Folding* & Pembersihan tanda baca (*regex cleaning*).
   * *Stopwords Removal* bahasa Indonesia.
   * *Term Frequency (TF)* pada kosakata gabungan (*Global Vocabulary*).
   * Perkalian titik (*Dot Product*) dibagi panjang vektor (*Euclidean Magnitude*).
3. **Penyajian Rekomendasi Top-5:** Menampilkan skor kemiripan (desimal & persentase), kata kunci beririsan, dan status presisi temu balik.
4. **Dashboard Evaluasi Presisi:**
   * **Mean Precision@3:** 73.5%
   * **Mean Precision@5:** 67.1%
   * **Mean Absolute Error (MAE):** 0.215
   * **Mean Absolute Percentage Error (MAPE):** 21.5% *(Kategori Prediksi Baik / Highly Accurate < 25%)*
5. **Simulasi Interaktif Alur Data:** Dilengkapi halaman animasi pipeline searah (`animasi_alur.html`) dan blueprint vektor (`diagram_alur_animasi.svg`) untuk FigCraft / Figma.

---

### Struktur Berkas
```text
wisata-sumbawa/
├── index.php                 # Halaman utama katalog wisata & pencarian
├── detail.php                # Halaman detail destinasi & hasil rekomendasi Top-5
├── evaluasi.php              # Dashboard evaluasi presisi kuantitatif (34 wisata)
├── koneksi.php               # Modul database & implementasi rumus Cosine Similarity
├── header.php                # Navbar navigasi Bootstrap 5
├── footer.php                # Footer identitas mahasiswa
├── pitch_deck.html           # Slide presentasi interaktif
├── animasi_alur.html         # Visualisasi animasi alur flow data searah
├── diagram_alur_animasi.svg  # Blueprint vektor FigCraft / Figma
├── database_wisata.sql       # Database dump MySQL / MariaDB (34 wisata)
├── dataset_wisata_sumbawa.csv# Salinan data format CSV
└── README.md                 # Dokumentasi proyek
```

---

### Cara Menjalankan Aplikasi di Lokal (Laragon / XAMPP)
1. **Clone repositori:**
   ```bash
   git clone https://github.com/Orenjikuso/sistem-rekomendasi-wisata-sumbawa.git
   ```
2. **Pindahkan folder proyek** ke direktori web server:
   * Laragon: `C:/laragon/www/wisata-sumbawa`
   * XAMPP: `C:/xampp/htdocs/wisata-sumbawa`
3. **Impor Database:**
   * Buka *phpMyAdmin* atau *HeidiSQL*.
   * Buat basis data baru bernama `rec_wisata_sumbawa`.
   * Impor berkas `database_wisata.sql`.
4. **Buka Aplikasi di Browser:**
   Akses `http://localhost/wisata-sumbawa/` melalui peramban web Anda.

---

### Tautan Terkait
* **Video Demo UTS (YouTube):** [https://youtu.be/MMxnEy7giNc](https://youtu.be/MMxnEy7giNc?si=b1iT8dpslzMgcgmy)
* **Google Colab Notebook:** [https://colab.research.google.com/drive/1N7jcAYG9pDzhQnLxHyQv6b9CjWNE1fxL](https://colab.research.google.com/drive/1N7jcAYG9pDzhQnLxHyQv6b9CjWNE1fxL?usp=sharing)
* **Google Drive Dataset:** [https://drive.google.com/drive/folders/1LQXzJXopiMBoKP-uRGZjISoMJYzwZQyn](https://drive.google.com/drive/folders/1LQXzJXopiMBoKP-uRGZjISoMJYzwZQyn?usp=sharing)
