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
),

rank_kategori AS (
	SELECT
		product_id,
		product_name,
		category,
        pendapatan,
		DENSE_RANK() OVER(
			PARTITION BY category
			ORDER BY pendapatan
		) AS ranking_kategori
	FROM revenue_kategori

)

SELECT
	product_id,
	product_name,
	category,
    pendapatan,
	ranking_kategori
FROM rank_kategori
WHERE ranking_kategori <=3;