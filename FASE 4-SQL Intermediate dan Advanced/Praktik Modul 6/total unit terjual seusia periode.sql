-- Manajer perusahaan ingin mengetahui total unit produk yang terjual pada setiap bulan selama periode data tersedia.

SELECT
    date_trunc('month', w.tanggal) as bulan,
    sum(f.qty) as total_unit_terjual
FROM dim_waktu as w
INNER JOIN fact_penjualan as f
    ON f.date_id = w.date_id
GROUP BY date_trunc('month', w.tanggal)
ORDER BY bulan;