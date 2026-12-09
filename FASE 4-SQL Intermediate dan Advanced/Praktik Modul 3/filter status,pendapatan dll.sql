-- Manajemen ingin mengetahui sales yang memiliki pendapatan di atas rata-rata pendapatan seluruh sales.

-- Cara 1 (Paling sering dipakai)
WITH revenue_sales AS (
    SELECT
        s.sales_id,
        s.sales_name,
        SUM(f.total_harga) AS pendapatan
    FROM dim_sales s
    JOIN fact_penjualan f
        ON f.sales_id = s.sales_id
    GROUP BY
        s.sales_id,
        s.sales_name
),

status_sales AS (
    SELECT
        sales_id,
        sales_name,
        pendapatan,
        ROUND(AVG(pendapatan) OVER()::numeric,2) AS avg_pendapatan,
        CASE
            WHEN pendapatan > AVG(pendapatan) OVER()
                THEN 'Di Atas Rata-rata'
            ELSE 'Di Bawah Rata-rata'
        END AS status,
        RANK() OVER(
            ORDER BY pendapatan DESC
        ) ranking
    FROM revenue_sales
)

SELECT *
FROM status_sales
WHERE status = 'Di Atas Rata-rata';

-- /==============================================================================
-- /==============================================================================
-- Cara 2 (Filter langsung tanpa alias)

WITH revenue_sales AS (
    SELECT
        s.sales_id,
        s.sales_name,
        SUM(f.total_harga) AS pendapatan
    FROM dim_sales s
    JOIN fact_penjualan f
        ON f.sales_id = s.sales_id
    GROUP BY
        s.sales_id,
        s.sales_name
)

SELECT
    sales_id,
    sales_name,
    pendapatan,
    RANK() OVER(
        ORDER BY pendapatan DESC
    )
FROM revenue_sales
WHERE pendapatan >
(
    SELECT AVG(pendapatan)
    FROM revenue_sales
);