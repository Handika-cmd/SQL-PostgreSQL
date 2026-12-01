-- fungsi Subquery dalam FROM digunakan untuk menghasilkan sebuah tabel sementara (derived table) yang kemudian diproses oleh query utama.

-- Bayangkan kita ingin menganalisis total unit terjual setiap produk, lalu mencari produk yang penjualannya lebih dari 30 unit.

-- Pertanyaan bisnis:

-- Manajemen ingin mengetahui 10 produk dengan total pendapatan tertinggi.

-- Kebutuhan:
-- 1. Tampilkan product_id.
-- 2. Tampilkan product_name.
-- 3. Tampilkan category.
-- 4. Tampilkan total_pendapatan.
-- 5. Gunakan Subquery dalam FROM.
-- 6. Urutkan pendapatan dari terbesar ke terkecil.
-- 7. Batasi hasil menjadi 10 produk.


SELECT
    hasil.product_id,
    hasil.product_name,
    hasil.category,
    hasil.total_pendapatan
FROM
    (
        SELECT
            p.product_id,
            p.product_name,
            p.category,
            round(SUM(f.total_harga)::numeric,2) as total_pendapatan
        FROM dim_produk as p
        INNER JOIN fact_penjualan as f
            ON f.product_id = p.product_id
        GROUP BY
            p.product_id,
            p.product_name,
            p.category
) as hasil
ORDER BY total_pendapatan DESC LIMIT 10;