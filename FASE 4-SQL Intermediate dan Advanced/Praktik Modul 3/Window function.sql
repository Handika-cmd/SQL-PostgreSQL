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

-- ==============================================================================
-- ==============================================================================

-- Cahellenge 02
-- Running Total (Akumulasi Penjualan)

-- Studi kasus bisnis:
-- Manajemen ingin melihat perkembangan akumulasi unit penjualan setiap sales berdasarkan transaksi.

SELECT
	sales_id,
	transaksi_id,
	qty,
	sum(qty) OVER(
		PARTITION BY sales_id
		ORDER BY transaksi_id
		) AS avg_qty
FROM fact_penjualan

-- ===========================================================================
-- ===========================================================================
-- Studi kasus bisnis:
-- Perusahaan ingin mengetahui rata-rata jumlah unit yang terjual pada setiap baris transaksi oleh masing-masing sales.
SELECT
	sales_id,
	transaksi_id,
	qty,
	avg(qty) over(
		PARTITION BY sales_id
		)
FROM fact_penjualan