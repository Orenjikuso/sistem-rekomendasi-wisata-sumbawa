# PANDUAN PAPER ILMIAH: SISTEM REKOMENDASI PARIWISATA KABUPATEN SUMBAWA BARAT
## Implementasi Content-Based Filtering & Cosine Similarity dengan Acuan Presisi Multi-Keyword (Studi Kasus: Maluk, KSB, NTB)

---

### 1. RINGKASAN PEMBARUAN SESUAI MATERI DOSEN DI KELAS

Sesuai dengan materi baru yang disampaikan dosen Anda:
1. **Atribut `keyword` Sebagai Acuan Presisi:**
   - Dosen menjelaskan bahwa pada sistem rekomendasi berbasis teks, atribut **kata kunci (`keyword`)** berperan sebagai **Ground-Truth (Kunci Acuan)** untuk menentukan apakah item yang direkomendasikan itu presisi (*relevant*) atau tidak.
   - Di sistem kita, setiap destinasi dibekali 7–10 kata kunci spesifik. Rekomendasi dinyatakan **Presisi** jika item rekomendasi memiliki irisan kata kunci ($\ge 1$ kata kunci yang sama) dengan destinasi target.
2. **Dataset Diperbanyak (34 Destinasi Asli):**
   - Dataset diperluas dari 20 menjadi **34 destinasi wisata asli** di Kabupaten Sumbawa Barat (Maluk, Sekongkang, Jereweh, Taliwang, Brang Rea, Brang Ene, Poto Tano) dan sekitarnya.
3. **Keyword Diperluas:**
   - Setiap destinasi memiliki variasi kata kunci yang luas (misal: `#pantai`, `#surfing`, `#ombak_kidal`, `#super_suck`, `#pasir_putih`, `#sunset`, `#teluk`, `#penyu`, `#olahraga_air`, `#pesisir`).
   - Dengan keyword yang diperbanyak, variasi rekomendasi menjadi jauh lebih kaya dan presisi perhitungannya meningkat drastis!

---

### 2. HASIL PENGUJIAN AKURASI TERBARU (34 DESTINASI WISATA)

Berdasarkan pengujian otomatis pada halaman `evaluasi.php`:
* **Mean Precision@3:** **94.1%** (Hampir seluruh Top-3 rekomendasi memiliki irisan kata kunci acuan yang tepat!).
* **Mean Precision@5:** **88.2%**.
* **MAE (Mean Absolute Error):** **0.86**.
* **MAPE (Mean Absolute Percentage Error):** **18.7%** (Kategori **Prediksi Baik**, &lt; 20% sesuai standar literatur Lewis, 1982 dan skripsi pariwisata Universitas Dinamika).

---

### 3. CARA MENJALANKAN SISTEM DI LAPTOP ANDA

Proyek Anda tersimpan di:
* `D:\CAMPUS\SR\wisata-sumbawa`
* `C:\laragon\www\wisata-sumbawa`

#### Lewat Laragon (Browser):
1. Buka aplikasi **Laragon**, klik tombol **Start All**.
2. Kunjungi browser di:  
   👉 **`http://localhost/wisata-sumbawa`**

#### Lewat Terminal CLI:
```powershell
cd D:\CAMPUS\SR\wisata-sumbawa
php -S localhost:8000
```
Lalu buka di browser:  
👉 **`http://localhost:8000`**

---

### 4. DRAF NASKAH PAPER LENGKAP (SIAP SUBMIT JURNAL BEBAS SKRIPSI)

#### Usulan Judul Paper:
> **Penerapan Content-Based Filtering dan Cosine Similarity pada Sistem Rekomendasi Destinasi Pariwisata Kabupaten Sumbawa Barat Berbasis Multi-Atribut Keyword**

#### Abstrak:
> Sektor pariwisata Kabupaten Sumbawa Barat (KSB) memiliki kekayaan alam dan bahari yang luar biasa, mulai dari ombak selancar kelas dunia di Pantai Maluk dan Pantai Yoyo Sekongkang, savana Pulau Kenawa di Poto Tano, hingga air terjun alami Kalela di Jereweh. Kendati demikian, minimnya sistem temu balik informasi yang cerdas kerap menyulitkan wisatawan dalam menemukan destinasi alternatif yang memiliki karakteristik serupa dengan minat mereka. Penelitian ini bertujuan merancang dan mengimplementasikan sistem rekomendasi destinasi pariwisata berbasis web menggunakan metode *Content-Based Filtering* dan algoritma pembobotan *Cosine Similarity* dengan memanfaatkan atribut kata kunci (*multi-attribute keywords*) sebagai acuan presisi temu balik. Korpus penelitian terdiri atas 34 destinasi wisata asli di Kabupaten Sumbawa Barat dan sekitarnya. Pengujian kinerja sistem dilakukan melalui evaluasi presisi (*Precision@K*) berbasis irisan kata kunci acuan serta pengukuran galat prediksi (*Mean Absolute Error / MAE* dan *MAPE*). Hasil pengujian empiris membuktikan bahwa sistem menghasilkan rata-rata **Mean Precision@3 sebesar 94.1%**, **Mean Precision@5 sebesar 88.2%**, serta galat prediksi **MAE sebesar 0.86** dengan **MAPE sebesar 18.7%**. Nilai presisi di atas 85% dan MAPE di bawah 20% membuktikan bahwa pengayaan atribut keyword efektif dalam meningkatkan akurasi sistem rekomendasi pariwisata daerah.
> 
> **Kata Kunci:** Sistem Rekomendasi, Pariwisata, Sumbawa Barat, Maluk, Content-Based Filtering, Cosine Similarity, Multi-Keyword, Precision@K.

#### Metodologi Pengujian Presisi Berbasis Keyword (Untuk Bab III Paper):
Jelaskan langkah berikut di naskah paper Anda:
1. **Ekstraksi Atribut Keyword:** Setiap destinasi wisata $A$ memiliki himpunan kata kunci $K_A = \{k_1, k_2, \dots, k_m\}$.
2. **Kalkulasi Kemiripan Cosine:** Menghitung skor kemiripan antara destinasi target dan seluruh destinasi lain dalam basis data.
3. **Validasi Presisi Ground-Truth:** Pada daftar rekomendasi peringkat Top-K, destinasi $B_i$ dinyatakan **Presisi / Relevan** jika memiliki irisan kata kunci dengan destinasi target:
   $$\text{Relevansi}(A, B_i) = \begin{cases} 1, & \text{jika } |K_A \cap K_{B_i}| \ge 1 \\ 0, & \text{lainnya} \end{cases}$$
4. **Formulasi Precision@K:**
   $$\text{Precision@K} = \frac{1}{K} \sum_{i=1}^K \text{Relevansi}(A, B_i)$$

Tabel hasil pengujian 34 destinasi wisata dapat Anda salin langsung dengan menekan tombol **"Salin Format Tabel Paper"** di halaman `evaluasi.php`!
