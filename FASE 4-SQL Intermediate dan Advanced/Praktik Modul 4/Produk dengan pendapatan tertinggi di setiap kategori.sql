-- Manajemen ingin mengetahui peringkat pendapatan produk di dalam masing-masing kategori.
WITH revenue_kategori AS(
	SELECT 
		p.product_id,
		p.product_name,
		p.category,
		SUM(f.total_harga) AS pendapatan
	FROM dim_produk AS p
	INNER JOIN fact_penjualan AS f
		ON f.product_id = p.product_id
	GROUP BY 
		p.product_id,
		p.product_name,
		p.category
)

SELECT 
	product_id,
	product_name,
	category,
	pendapatan,
	dense_rank() over(
		PARTITION BY category
		ORDER BY pendapatan DESC
	) AS ranking_produk
FROM revenue_kategori;