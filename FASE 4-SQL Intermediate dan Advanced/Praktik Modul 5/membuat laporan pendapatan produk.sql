-- Manajemen ingin membuat laporan pendapatan produk secara bertingkat.

-- Buat query yang menghasilkan:
-- 1. Pendapatan berdasarkan category dan subcategory.
-- 2. Subtotal pendapatan setiap category.
-- 3. Grand total seluruh pendapatan.

SELECT 
	p.category,
	p.product_name,
	sum(f.total_harga) AS pendapatan
FROM dim_produk AS p
INNER JOIN fact_penjualan AS f
	ON f.product_id = p.product_id
GROUP BY ROLLUP (
	p.category,
	p.product_name
);