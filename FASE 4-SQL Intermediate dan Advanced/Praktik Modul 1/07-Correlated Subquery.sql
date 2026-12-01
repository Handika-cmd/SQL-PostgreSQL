Correlated Subquery adalah Subquery yang bergantung pada nilai dari Outer Query (query utama).
Artinya, Subquery menggunakan kolom dari query utama untuk menjalankan pemeriksaan.

contoh Pertanyaan bisnis:

Manajemen ingin mencari produk yang memiliki total unit terjual lebih dari 15 unit.

Kebutuhan query:
1. Tampilkan product_id.
2. Tampilkan product_name.
3. Tampilkan category.
4. Tampilkan selling_price.
5. Gunakan Correlated Subquery dengan SUM(f.qty).
6. Urutkan berdasarkan total unit terjual dari terbesar ke terkecil.




SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.selling_price,
    (
        SELECT SUM(f.qty)
        FROM fact_penjualan as f
        WHERE f.product_id = p.product_id
    ) as Total_Unit_terjual
FROM dim_produk as p
WHERE (
    SELECT SUM(f.qty)
    FROM fact_penjualan as f 
    WHERE f.product_id = p.product_id
) <10
order by Total_Unit_terjual DESC;

-- Manajemen ingin mencari produk yang memiliki total unit terjual lebih dari 15 unit.
SELECT
    p.product_id,
    p.product_name,
    p.category,
    (
        SELECT SUM(f.qty)
        FROM fact_penjualan as f
        WHERE f.product_id = p.product_id
    ) as total_unit_terjual
FROM dim_produk as p
WHERE
    (
        SELECT SUM(f.qty)
        FROM fact_penjualan as f
        where f.product_id = p.product_id
    )>=20
ORDER BY total_unit_terjual 


-- studi kasus bisnis:
-- Kapan menggunakan Correlated Subquery?

-- Contohnya ketika kamu ingin mencari produk yang harga jualnya lebih tinggi daripada rata-rata harga produk dalam kategorinya sendiri.

-- Ini cocok menggunakan Correlated Subquery karena setiap produk dibandingkan dengan rata-rata kategori miliknya.

SELECT
    p.product_name,
    p.category,
    p.selling_price
FROM dim_produk as p
WHERE p.selling_price >(
    SELECT AVG(p2.selling_price)
    FROM dim_produk as p2
    WHERE p2.category = p.category
);