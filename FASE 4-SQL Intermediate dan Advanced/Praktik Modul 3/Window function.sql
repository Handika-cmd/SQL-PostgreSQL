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

-- =============================================================================================
-- =============================================================================================
-- praktik 01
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

-- =============================================================================================
-- =============================================================================================
-- Parktik 02-COUNT() OVER()
-- Studi Kasus Bisnis:
-- Perusahaan ingin mengetahui berapa banyak baris transaksi yang dimiliki setiap sales, sambil tetap menampilkan detail transaksinya.
SELECT 
	sales_id,
	transaksi_id,
	qty,
	count(*) over(
		PARTITION BY sales_id
	) AS jumlah_baris_transaksi_sales
FROM fact_penjualan

-- Praktik 03-MIN() MAX() OVER()
-- Studi Kasus Bisnis:
-- Perusahaan ingin mengetahui quantity terkecil dan terbesar yang pernah terjual oleh setiap sales.
SELECT
	sales_id,
	min(qty) over(
		PARTITION BY sales_id
	) AS qty_terkecil,
	max(qty) OVER(
		PARTITION BY sales_id
	) AS qty_terbesar
FROM fact_penjualan

-- ================================================================================================
-- ================================================================================================
-- Praktik 04 — Kombinasi beberapa Window Functions

-- Studi kasus bisnis:
-- Manajemen ingin melihat performa setiap sales berdasarkan detail transaksi, sekaligus mengetahui total unit, rata-rata unit, dan jumlah baris transaksi masing-masing sales.
SELECT
	sales_id,
	transaksi_id,
	qty,
	sum(qty) OVER(
		PARTITION BY sales_id
	) AS total_qty_sales,
	AVG(qty) OVER(
		PARTITION BY sales_id
	) AS Rata_rata_qty_sales,
	count(*) OVER(
		PARTITION BY sales_id
	) AS Jumlah_transaksi
FROM fact_penjualan;


-- ====================================================================================================
-- ====================================================================================================
-- Praktik 05 - Kombinasi dua materi WF + CTE

-- Studi Kasus:
-- Manajemen ingin melihat total pendapatan setiap sales beserta persentase kontribusinya terhadap keseluruhan pendapatan perusahaan.

-- Kita akan menggunakan:
-- - CTE untuk menghitung pendapatan setiap sales.
-- - SUM() OVER() untuk menghitung total pendapatan perusahaan.
-- - Perhitungan persentase kontribusi.
-- Ini penting karena pola tersebut sering digunakan untuk membuat analisis performa sales dan KPI bisnis.


WITH kontribusi_sales AS (
    SELECT
        s.sales_id,
        s.sales_name,
        SUM(f.total_harga) AS total_pendapatan_persales,
        ROUND(
            (SUM(f.total_harga)::NUMERIC / SUM(SUM(f.total_harga)) OVER ()) * 100, 
            2
        ) AS kontribusi_sales
    FROM dim_sales AS s
    INNER JOIN fact_penjualan AS f
        ON f.sales_id = s.sales_id
    GROUP BY
        s.sales_id,
        s.sales_name
)
SELECT 
    sales_id,
    sales_name,
    total_pendapatan_persales,
    kontribusi_sales,
    CASE 
        WHEN kontribusi_sales >= 0.75 THEN 'Kontribusi Tinggi'
        WHEN kontribusi_sales >= 0.25 THEN 'Kontribusi Sedang'
        ELSE 'Sangat Rendah'
    END AS status
FROM kontribusi_sales
ORDER BY total_pendapatan_persales DESC;