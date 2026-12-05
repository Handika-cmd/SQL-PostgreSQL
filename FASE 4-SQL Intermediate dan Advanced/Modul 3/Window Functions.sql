-- fungsi yang melakukan perhitungan pada sekumpulan baris yang terkait dengan baris saat ini (disebut "jendela" atau window) tanpa menggabungkan atau meringkas baris-baris tersebut menjadi satu baris hasil. Berbeda dengan GROUP BY yang menciutkan jumlah baris, window function tetap mempertahankan setiap baris asli sambil menambahkan hasil perhitungan di kolom baru.

-- Cara Kerja Dasar
-- Window function selalu memakai klausa OVER() untuk menentukan cakupan baris yang dihitung:
-- • PARTITION BY: Membagi data ke dalam kelompok-kelompok (misalnya per departemen atau kategori) agar perhitungan diulang di tiap kelompok.
-- • ORDER BY (di dalam OVER()): Mengatur urutan baris di dalam jendela sebelum fungsi dijalankan.

