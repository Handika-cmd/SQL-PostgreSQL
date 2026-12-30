-- Kasus bisnis:

-- Manajer ingin membandingkan performa Tokopedia dan Shopee berdasarkan kategori produk.

-- Buat laporan dengan kolom:
-- - category
-- - pendapatan_tokopedia
-- - pendapatan_shopee
-- - qty_tokopedia
-- - qty_shopee
-- - transaksi_tokopedia
-- - transaksi_shopee

SELECT
    p.category,
    SUM(CASE WHEN channel ='Tokopedia' THEN f.total_harga else 0 END) AS pendapatan_tokopedia,
    SUM(CASE WHEN channel ='Shopee' THEN f.total_harga ELSE 0 END) AS pendapatan_shopee,
    SUM(CASE WHEN channel ='Tokopedia' THEN f.qty  ELSE 0 END) AS qty_tokopedia,
    SUM(CASE WHEN channel ='Shopee' THEN f.qty ELSE 0 END) AS qty_shopee,
    COUNT(DISTINCT CASE WHEN channel ='Tokopedia' THEN f.transaksi_id  END) AS transaksi_tokopedia,
    COUNT(DISTINCT CASE WHEN channel ='Shopee' THEN f.transaksi_id END) AS transaksi_shopee
FROM dim_produk as p
INNER JOIN fact_penjualan as f
    on f.product_id = p.product_id
GROUP BY p.category;