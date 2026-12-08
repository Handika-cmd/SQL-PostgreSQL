--Manajemen ingin mengetahui kontribusi revenue setiap produk terhadap total revenue kategorinya.

WITH revenue_produk as (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(f.total_harga) as total_revenue
    FROM dim_produk as p
    INNER JOIN fact_penjualan as f
        on f.product_id = p.product_id
    GROUP BY
        p.product_id,
        p.product_name,
        p.category
)
SELECT
    product_id,
    product_name,
    category,
    total_revenue,
    round(
        (total_revenue)::NUMERIC/SUM(total_revenue) OVER(PARTITION BY category)*100,2
    ) as kontribusi_produk
FROM revenue_produk
