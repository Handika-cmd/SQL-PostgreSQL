-- Manajer ingin mengetahui total pendapatan setiap bulan dengan format periode seperti Jan 2026, Feb 2026, dan seterusnya.

SELECT
    to_char(w.tanggal, 'Month YYYY') AS periode,
    SUM(f.total_harga) AS total_revenue
FROM dim_waktu as w
INNER JOIN fact_penjualan as f
    ON f.date_id = w.date_id
GROUP BY 
    date_trunc('Month', w.tanggal),
    to_char(w.tanggal, 'Month YYYY')
ORDER BY date_trunc('Month', w.tanggal);