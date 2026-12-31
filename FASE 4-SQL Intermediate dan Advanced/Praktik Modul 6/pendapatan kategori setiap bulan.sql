SELECT
    p.category,
    EXTRACT(MONTH FROM w.tanggal) AS bulan,
    SUM(f.total_harga) AS pendapatan
FROM dim_waktu as w
INNER JOIN fact_penjualan as f
    ON f.date_id = w.date_id
INNER JOIN dim_produk as p
    ON f.product_id = p.product_id
GROUP BY p.category, EXTRACT( MONTH FROM w.tanggal)
ORDER BY bulan;