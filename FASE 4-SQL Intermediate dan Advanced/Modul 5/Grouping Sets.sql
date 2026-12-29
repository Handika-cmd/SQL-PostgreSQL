--Studi kasus: Manajemen ingin membandingkan pendapatan setiap kategori produk dan setiap channel penjualan,
-- sekaligus mengetahui total pendapatan perusahaan.
--
--Buat query dengan ketentuan:
--1. Tampilkan category.
--2. Tampilkan channel.
--3. Hitung total_pendapatan.
--4. Gunakan INNER JOIN untuk menghubungkan tabel.
--5. Gunakan GROUPING SETS untuk menghasilkan:
--   - Total berdasarkan kategori.
--   - Total berdasarkan channel.
--   - Total keseluruhan.

SELECT
    p.category,
    f.channel,
    sum(f.total_harga) as pendapatan
FROM dim_produk as p
INNER JOIN fact_penjualan as f
    ON p.product_id = p.product_id
GROUP BY GROUPING SETS(
    (p.category),
    (f.channel),
    ()
);