-- Praktik mandiri
-- Pertanyaan bisnis:

-- Manajemen ingin mengetahui kategori produk dengan total pendapatan tertinggi.

-- Kebutuhan:
-- 1. Tampilkan category.
-- 2. Tampilkan total_pendapatan.
-- 3. Gunakan CTE dengan nama pendapatan_kategori.
-- 4. Hitung pendapatan menggunakan SUM(f.total_harga).
-- 5. Gabungkan dim_produk dan fact_penjualan menggunakan JOIN.
-- 6. Kelompokkan berdasarkan kategori.
-- 7. Urutkan pendapatan dari terbesar ke terkecil.

WITH data_pendapatan as(
    SELECT p.category,
        SUM(f.total_harga) as total_pendapatan
    FROM dim_produk as p
    INNER JOIN fact_penjualan as f
        on f.product_id = p.product_id
    GROUP BY p.category
)

SELECT
    category,
    total_pendapatan
FROM data_pendapatan
ORDER BY total_pendapatan DESC;

-- ========================================================================
-- Studi Kasus
-- Pertanyaan bisnis:
        -- Manajemen ingin mengetahui total pendapatan, jumlah unit terjual, dan jumlah transaksi pada setiap kategori produk.
        
WITH detail_produk AS ( 
	SELECT 
		p.category,
		sum(f.total_harga) AS total_pendapatan,
		sum(f.qty) AS total_unit_terjual,
		count(*) AS jumlah_transaksi
	FROM dim_produk AS p
	INNER JOIN fact_penjualan AS f
		ON f.product_id = p.product_id
	GROUP BY p.category
)

SELECT 
	category,
	total_pendapatan,
	total_unit_terjual,
	jumlah_transaksi
FROM detail_produk
ORDER BY total_pendapatan DESC, total_unit_terjual , jumlah_transaksi DESC;