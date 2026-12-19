--COUNT
SELECT 
COUNT (*) AS total_orders
FROM `bigquery-public-data.thelook_ecommerce.orders`;

--gimana caranya mau ambil total order selama 2025
SELECT
  COUNT(*) AS total_order,
  COUNT(DISTINCT order_id) AS total_order2,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`


--berapa banyak total order dan total item dari masing-masing gender selama tahun 2025
SELECT
  gender,
  COUNT(DISTINCT order_id) AS total_order,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY gender

SELECT
  gender,
  status,
  COUNT(DISTINCT order_id) AS total_order,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
-- GROUP BY gender, status
GROUP BY 1,2;
ORDER BY 1 DESC;

--Urutannya WHERE -> GROUP BY -> ORDER BY -> LIMIT

-- mau ambil total order > 5000
SELECT
  status,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1
HAVING SUM(num_of_item)>5000;

-- berapa banyak rata-rata item yang dibeli untuk setiap status selama tahun 2025
SELECT
  status,
  gender,
  ROUND(AVG(num_of_item),2) AS avg_total_item,
  AVG(ROUND(num_of_item,2)) AS rata2_total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1,2;

-- keluarin status, gender, total_item, rata-rata_item, nilai minimum item, dan nilai maksimum item dalam 1 query
SELECT
  status,
  gender,
  SUM(num_of_item) AS total_item,
  AVG(num_of_item) AS rata2_total_item,
  MIN(num_of_item) AS min_item,
  MAX(num_of_item) AS max_item,
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1,2
HAVING total_item > 1000
ORDER BY 1,2;

--Berapa jumlah order dengan status Shipped? (Tabel: orders)
SELECT
  status,
  COUNT (DISTINCT order_id) AS total_order,
  SUM(num_of_item) AS total_item,
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE (status) = 'Shipped' 
GROUP BY 1;

-- Untuk produk kategori Jeans, berapa rata-rata biaya (cost) dan rata-rata harga retailnya? Bulatkan 2 angka di belakang koma. (Tabel: products)
SELECT
  category,
  ROUND(AVG(retail_price),2) AS avg_price,
  ROUND(AVG(cost),2) AS avg_cost,
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE category='Jeans'
GROUP BY 1;


