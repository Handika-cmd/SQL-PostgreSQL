-- Bagaimana jika kita ingin produk dengan pendapatan sama mendapatkan ranking yang sama, tetapi tidak ingin ada ranking yang dilewati?

WITH revenue_produk AS(
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(f.total_harga) AS total_pendapatan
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
    total_pendapatan,
    DENSE_RANK() OVER(
        ORDER BY total_pendapatan DESC
    ) AS ranking_produk
FROM revenue_produk 
ORDER BY ranking_produk LIMIT 10;