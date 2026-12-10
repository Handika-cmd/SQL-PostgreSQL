-- Manajemen ingin mengetahui peringkat produk berdasarkan total pendapatan. Mereka ingin membandingkan tiga metode ranking untuk melihat bagaimana sistem menangani produk dengan pendapatan yang sama (ties).


WITH revenue_produk as(
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(f.total_harga) AS total_pendapatan
    FROM dim_produk as p
    INNER JOIN fact_penjualan as f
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
    ROW_NUMBER() OVER(
        ORDER BY total_pendapatan DESC
    ) AS row_number,
    RANK() over(
        ORDER BY total_pendapatan DESC
    ) AS rank,
    DENSE_RANK() OVER(
        ORDER BY total_pendapatan DESC
    ) AS dense_rank
FROM revenue_produk