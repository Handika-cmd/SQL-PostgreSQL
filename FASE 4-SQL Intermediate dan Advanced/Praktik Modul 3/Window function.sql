SELECT 
	sales_id,
	qty,
	sum(qty) over(
		PARTITION BY sales_id
	) AS total_unit_perusahaan
FROM fact_penjualan

-- =========================================================================================
-- =========================================================================================

-- PRAKTIK 01
-- Total unit penjualan setiap sales
-- Sekarang kita praktik!

-- Studi kasus bisnis:

-- Manajemen ingin mengetahui setiap transaksi beserta total unit produk yang berhasil dijual oleh sales terkait.

SELECT
	sales_id,
	qty,
	sum(qty) over(
		PARTITION BY sales_id
	)
FROM fact_penjualan;