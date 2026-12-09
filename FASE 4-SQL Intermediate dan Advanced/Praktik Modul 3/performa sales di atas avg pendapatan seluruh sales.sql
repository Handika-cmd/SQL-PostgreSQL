-- Manajemen ingin mengetahui sales mana yang performanya berada di atas rata-rata pendapatan seluruh sales.

WITH revenue_sales AS(
	select
		s.sales_id,
		s.sales_name,
		sum(f.total_harga) AS pendapatan
	FROM dim_sales as s
	INNER join fact_penjualan as f
		on f.sales_id = s.sales_id
	GROUP by s.sales_id, s.sales_name
)

SELECT
	sales_id,
	sales_name,
	round(avg(pendapatan) over()::numeric,2) AS avg_pendapatan,
	case
		WHEN pendapatan > avg(pendapatan) over() THEN 'Di Atas Rata-rata'
		ELSE 'Di bawah Rata-rata'
	END AS status
FROM revenue_sales