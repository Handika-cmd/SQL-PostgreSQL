-- Manajemen ingin membuat laporan pendapatan dengan tiga tingkat agregasi:
-- 1. Total pendapatan berdasarkan kategori produk.
-- 2. Total pendapatan berdasarkan sales.
-- 3. Total pendapatan keseluruhan perusahaan.

SELECT
    p.category,
    s.sales_name,
    SUM(f.total_harga) AS total_pendapatan,
    GROUPING(p.category) AS status_category,
    GROUPING(s.sales_name) AS status_sales
FROM fact_penjualan as f
INNER JOIN dim_produk as p
    ON p.product_id = f.product_id
INNER JOIN dim_sales as s
    ON s.sales_id = f.sales_id
GROUP BY GROUPING SETS(
    (p.category),
    (s.sales_name),
    ()
);