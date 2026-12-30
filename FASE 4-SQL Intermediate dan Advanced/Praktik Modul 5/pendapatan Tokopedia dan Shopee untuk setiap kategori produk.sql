--Studi Kasus:
--perusahaan ingin mengetahui pendapatan Tokopedia dan Shopee untuk setiap kategori produk.

SELECT
    p.category,
    SUM(CASE WHEN f.channel = 'Tokopedia' THEN f.total_harga else 0 END) AS pendapatan_tokopedia,
    SUM(CASE WHEN f.channel ='Shopee' THEN f.total_harga else 0 END) AS pendapatan_shopee
FROM dim_produk as p
INNER JOIN fact_penjualan as f
    ON f.product_id = p.product_id
GROUP BY p.category;


-- Studi Kasus 2:
-- Manajer ingin membandingkan pendapatan dan jumlah unit terjual berdasarkan kategori produk, khusus untuk Tokopedia dan Shopee.

SELECT
    p.category,
    SUM(CASE WHEN f.channel ='Tokopedia' THEN f.total_harga ELSE 0 END) AS tokopedia_revenue,
    SUM(CASE WHEN f.channel ='Shopee' THEN f.total_harga ELSE 0 END) AS shopee_revenue,
    SUM(CASE WHEN f.channel ='Tokopedia' THEN f.qty ELSE 0 END) AS units_sold_on_tokopedia,
    SUM(CASE WHEN f.channel ='Shopee' THEN f.qty ELSE 0 END ) AS units_sold_on_shopee
FROM dim_produk as p
INNER JOIN fact_penjualan as f
    on f.product_id = p.product_id
GROUP BY p.category;