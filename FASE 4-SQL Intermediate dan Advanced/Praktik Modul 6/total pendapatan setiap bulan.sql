SELECT
    EXTRACT(MONTH FROM w.tanggal) AS bulan,
    SUM(f.total_harga) AS pendapatan
FROM dim_waktu AS w
INNER JOIN fact_penjualan AS f
    ON f.date_id = w.date_id
GROUP BY EXTRACT(MONTH FROM w.tanggal)
ORDER BY bulan;