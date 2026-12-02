-- Studi Kasus:
    --Manajemen ingin mengetahui total pendapatan, jumlah unit terjual, dan jumlah transaksi pada setiap kategori produk.

WITH pendapatan_kategori AS (
	SELECT 
		p.category,
		sum(f.total_harga) AS total_pendapatan,
		sum(f.qty) AS total_unit_terjual
	FROM dim_produk AS p 
	INNER JOIN fact_penjualan AS f 
		ON f.product_id = p.product_id 
	GROUP BY p.category
),

volume_transaksi AS (
	SELECT
		p.category,
		count(DISTINCT f.transaksi_id) AS jumlah_transaksi
	FROM dim_produk AS p
	INNER JOIN fact_penjualan AS f
		ON f.product_id = p.product_id
	GROUP BY p.category
)

SELECT 
	pk.category,
	pk.total_pendapatan,
	pk.total_unit_terjual,
	vt.jumlah_transaksi
FROM pendapatan_kategori AS pk
INNER JOIN volume_transaksi AS vt
	ON pk.category = vt.category
ORDER BY total_pendapatan DESC;