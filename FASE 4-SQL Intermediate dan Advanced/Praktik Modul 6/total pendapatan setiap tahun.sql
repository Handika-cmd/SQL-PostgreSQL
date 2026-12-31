--Manajer ingin mengetahui total pendapatan perusahaan berdasarkan tahun.

SELECT
    EXTRACT(YEAR FROM w.tanggal) AS tahun,
    SUM(f.total_harga) AS pendapatan
FROM dim_waktu as w
INNER JOIN fact_penjualan as f
    ON f.date_id = w.date_id
GROUP BY EXTRACT(YEAR FROM w.tanggal)
ORDER BY tahun