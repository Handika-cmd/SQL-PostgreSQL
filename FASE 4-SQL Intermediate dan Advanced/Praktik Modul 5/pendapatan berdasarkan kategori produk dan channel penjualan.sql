-- Studi kasus:

-- Manajemen ingin menganalisis pendapatan berdasarkan kategori produk dan channel penjualan.

-- Buat query yang menghasilkan:
-- 1. Pendapatan setiap kombinasi kategori dan channel.
-- 2. Total pendapatan setiap kategori.
-- 3. Total pendapatan setiap channel.
-- 4. Grand Total perusahaan.

SELECT
    p.category,
    f.channel,
    sum(f.total_harga) AS pendapatan
FROM dim_produk as p
INNER JOIN fact_penjualan as f
    on f.product_id = p.product_id
GROUP BY CUBE(
    p.category,
    f.channel
)
ORDER BY 
    GROUPING (p.category),
    GROUPING (f.channel),
    p.category,
    f.channel;