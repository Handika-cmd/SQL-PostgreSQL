-- Studi Kasus:
    --Manajemen ingin mengetahui total pendapatan, jumlah unit terjual, dan jumlah transaksi pada setiap kategori produk.

WITH pendapatan_kategori AS (
	SELECT 
		p.category,
		sum(f.total_harga) AS total_pendapatan,
		sum(f.qty) AS total_unit_terjual
	FROM dim_produk AS p 
	INNER JOIN fact_penjualan AS f 
		ON f.product_id = p.product_id 
	GROUP BY p.category
),

volume_transaksi AS (
	SELECT
		p.category,
		count(DISTINCT f.transaksi_id) AS jumlah_transaksi
	FROM dim_produk AS p
	INNER JOIN fact_penjualan AS f
		ON f.product_id = p.product_id
	GROUP BY p.category
)

SELECT 
	pk.category,
	pk.total_pendapatan,
	pk.total_unit_terjual,
	vt.jumlah_transaksi
FROM pendapatan_kategori AS pk
INNER JOIN volume_transaksi AS vt
	ON pk.category = vt.category
ORDER BY total_pendapatan DESC;

-- =================================================================================================
-- =================================================================================================
-- =================================================================================================
-- =================================================================================================
-- Challengen level 2:
--	Studi Kasus:
--		Manajemen ingin mengetahui kontribusi pendapatan setiap kategori 
--		terhadap keseluruhan pendapatan perusahaan.

WITH pendapatan_kategori as (
    SELECT
        p.category,
        SUM(f.total_harga) as total_pendapatan
    FROM dim_produk as p
    INNER JOIN fact_penjualan as f
        on f.product_id = p.product_id
    GROUP BY p.category
),

pendapatan_perusahaan as( 
    SELECT
        sum(total_harga) as total_pendapatan_perusahaan
    FROM fact_penjualan
)

SELECT
    pk.category,
    pk.total_pendapatan,
    round(
        (pk.total_pendapatan::NUMERIC/
        pp.total_pendapatan_perusahaan)*100,2
    ) as Presentase_kontribusi,
	CASE 
		WHEN (pk.total_pendapatan::NUMERIC/
        pp.total_pendapatan_perusahaan)*100 >=20 THEN  'Kontribusi Tinggi'
		WHEN (pk.total_pendapatan::NUMERIC/
        pp.total_pendapatan_perusahaan)*100 >=15 THEN 'Kontribusi Sedang'
		ELSE  'Kontribusi Rendah'
	END as Status_Kontribusi
FROM pendapatan_kategori as pk
CROSS JOIN pendapatan_perusahaan as pp
ORDER BY total_pendapatan DESC;

-- =============================================================================
-- =============================================================================
--Studi Kasus Bisnis:
--kontribusi pendapatan setiap sales terhadap keseluruhan pendapatan perusahaan.


WITH pendapatan_sales AS (
SELECT 
	s.sales_name,
	sum(f.total_harga) AS total_pendapatan
FROM dim_sales AS s
INNER JOIN fact_penjualan AS f
	ON f.sales_id = s.sales_id
GROUP BY s.sales_name
),

pendapatan_perusahaan AS (
SELECT 
	sum(total_harga) AS total_pendapatan_perusahaan
FROM fact_penjualan
),

kontribusi_sales as(
SELECT
	ps.sales_name,
	ps.total_pendapatan,
	round(
		(ps.total_pendapatan::NUMERIC/pp.total_pendapatan_perusahaan)*100,2
	) AS persentase_kontribusi
FROM pendapatan_sales AS ps
CROSS JOIN pendapatan_perusahaan AS pp
)

SELECT
	sales_name,
	total_pendapatan,
	persentase_kontribusi,
	CASE 
		WHEN persentase_kontribusi >= 1.50 THEN 'Kontribusi Sangat Tinggi'
		WHEN persentase_kontribusi >= 0.70 THEN 'Kontribusi Tinggi'
		WHEN persentase_kontribusi >= 0.30 THEN 'Kontribusi Sedang'
		WHEN persentase_kontribusi >= 0.10 THEN 'Kontribusi Rendah'
		ELSE 'Kontribusi Sangat Rendah'
	END AS status_kontribusi
	
FROM kontribusi_sales
ORDER BY persentase_kontribusi DESC;



-- Manajemen ingin mengetahui performa setiap sales berdasarkan:
-- - Total pendapatan.
-- - Jumlah transaksi.
-- - Rata-rata nilai transaksi.
-- - Persentase kontribusi pendapatan.

WITH pendapatan_sales as (
	SELECT
		s.sales_id,
		s.sales_name,
		sum(f.total_harga) AS total_pendapatan,
		COUNT(f.transaksi_id) AS jumlah_transaksi,
		(
			SELECT round(AVG(data_transaksi.total_pertransaksi)::numeric,2)
			FROM(
				SELECT
					f2.sales_id,
					sum(total_harga) as total_pertransaksi
				FROM fact_penjualan AS f2
				WHERE f2.sales_id = s.sales_id
				group by f2.sales_id
			) as data_transaksi
		) as Rata_rata_nilai_transaksi
	FROM dim_sales AS s
	INNER JOIN fact_penjualan as f
		on f.sales_id = s.sales_id
	GROUP BY
		s.sales_id,
		s.sales_name
),

pendapatan_perusahaan AS(
	SELECT
		SUM(total_harga) AS total_pendapatan_perusahaan
	FROM fact_penjualan
),

kontribusi_sales AS (
	SELECT
		ps.sales_id,
		ps.sales_name,
		ps.total_pendapatan,
		ps.jumlah_transaksi,
		ps.Rata_rata_nilai_transaksi,
		round(AVG(ps.total_pendapatan::NUMERIC/pp.total_pendapatan_perusahaan)*100,2
		) AS persentase_kontribusi
	FROM pendapatan_sales AS ps
	CROSS JOIN pendapatan_perusahaan AS pp
	GROUP BY 
		ps.sales_id,
		ps.sales_name,
		ps.total_pendapatan,
		ps.jumlah_transaksi,
		ps.Rata_rata_nilai_transaksi
)

SELECT
	sales_name,
	total_pendapatan,
	jumlah_transaksi,
	Rata_rata_nilai_transaksi,
	persentase_kontribusi
FROM kontribusi_sales
GROUP BY
	sales_id,
	sales_name,
	total_pendapatan,
	jumlah_transaksi,
	Rata_rata_nilai_transaksi,
	persentase_kontribusi
ORDER BY persentase_kontribusi desc;