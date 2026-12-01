-- Apa itu CTE?
-- CTE adalah cara membuat hasil query sementara yang diberi nama, kemudian digunakan oleh query utama.
-- CTE ditulis menggunakan keyword WITH.
-- Sederhananya, CTE membantu kita memecah query yang kompleks menjadi beberapa bagian yang lebih mudah dibaca dan dikelola.

-- contoh Studi Kasus Bisnis:
-- Manajemen ingin mengetahui 10 produk dengan total pendapatan tertinggi.

WITH penjualan_produk as(
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(f.total_harga) as total_pendapatan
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
    total_pendapatan
FROM penjualan_produk
ORDER BY total_pendapatan DESC
LIMIT 10;

-- Praktik mandiri
-- Pertanyaan bisnis:

-- Manajemen ingin mengetahui kategori produk dengan total pendapatan tertinggi.

-- Kebutuhan:
-- 1. Tampilkan category.
-- 2. Tampilkan total_pendapatan.
-- 3. Gunakan CTE dengan nama pendapatan_kategori.
-- 4. Hitung pendapatan menggunakan SUM(f.total_harga).
-- 5. Gabungkan dim_produk dan fact_penjualan menggunakan JOIN.
-- 6. Kelompokkan berdasarkan kategori.
-- 7. Urutkan pendapatan dari terbesar ke terkecil.

WITH data_pendapatan as(
    SELECT p.category,
        SUM(f.total_harga) as total_pendapatan
    FROM dim_produk as p
    INNER JOIN fact_penjualan as f
        on f.product_id = p.product_id
    GROUP BY p.category
)

SELECT
    category,
    total_pendapatan
FROM data_pendapatan
ORDER BY total_pendapatan DESC;