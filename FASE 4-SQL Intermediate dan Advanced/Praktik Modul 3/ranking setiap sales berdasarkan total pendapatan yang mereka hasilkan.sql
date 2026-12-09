-- Manajemen ingin mengetahui ranking setiap sales berdasarkan total pendapatan yang mereka hasilkan.

WITH revenue_sales AS(
    SELECT
        s.sales_id,
        s.sales_name,
        SUM(f.total_harga) AS pendapatan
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
    pendapatan,
    round(
        pendapatan::numeric/sum(pendapatan) over()*100,2
    ) AS kontribusi,
    rank() OVER(
        ORDER BY pendapatan DESC
    )
FROM revenue_sales