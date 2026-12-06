SELECT 
	sales_id,
	qty,
	sum(qty) over(
		PARTITION BY sales_id
	) AS total_unit_perusahaan
FROM fact_penjualan