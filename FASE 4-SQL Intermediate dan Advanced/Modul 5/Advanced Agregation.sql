-- Module 05 — Advanced Aggregation
-- Ada tiga konsep utama:
-- 1. GROUPING SETS
-- 2. ROLLUP
-- 3. CUBE
-- ==============================================================

-- 1. Memahami GROUPING SETS
-- GROUPING SETS di SQL adalah perluasan dari klausa GROUP BY untuk menghitung beberapa kombinasi pengelompokan sekaligus dalam satu kueri.

-- Contoh:
-- manajemen meminta tiga laporan sekaligus
-- - Total pendapatan berdasarkan kategori.
-- - Total pendapatan berdasarkan sales.
-- - Total pendapatan seluruh perusahaan.
SELECT
    p.category,
    s.sales_name,
    SUM(f.total_harga) AS total_pendapatan,
    GROUPING(p.category) AS status_category,
    GROUPING(s.sales_name) AS status_sales
FROM fact_penjualan as f
INNER JOIN dim_produk as p
    ON f.product_id = p.product_id
INNER JOIN dim_sales as s
    ON f.sales_id = s.sales_id
GROUP BY GROUPING SETS(
    (p.category),
    (s.sales_name),
    ()
);
-- ==============================================================
-- ==============================================================

-- 1. Memahami ROLLUP
-- Ingat, GROUPING SETS memungkinkan kita menentukan beberapa tingkat agregasi secara manual.

-- Nah, ROLLUP lebih praktis untuk membuat laporan bertingkat (hierarchical aggregation), karena PostgreSQL menghasilkan subtotal secara otomatis.

-- Misalnya, manajemen ingin melihat:
-- 1. Pendapatan setiap sales dalam setiap kategori.
-- 2. Subtotal pendapatan setiap kategori.
-- 3. Total pendapatan seluruh perusahaan.
-- Kita bisa menggunakan ROLLUP.

SELECT
    p.category,
    s.sales_name,
    SUM(f.total_harga) AS total_pendapatan
FROM fact_penjualan AS f
INNER JOIN dim_produk AS p
    ON p.product_id = f.product_id
INNER JOIN dim_sales AS s
    ON s.sales_id = f.sales_id
GROUP BY ROLLUP(
    p.category,
    s.sales_name
);


