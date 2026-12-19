----Query 1
SELECT *
FROM `bigquery-public-data.thelook_ecommerce.users`
LIMIT 20;

----Query 2
SELECT 
order_id,
status,
created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

----Query 3
SELECT 
order_id,
status,
created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
ORDER BY created_at desc
LIMIT 10;

----Query 4
SELECT
order_id,
status,
created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status = 'Complete'
LIMIT 10;

SELECT
DISTINCT status
FROM `bigquery-public-data.thelook_ecommerce.orders`;

SELECT
order_id,
status,
created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
--WHERE LOWER (status) ='complete'
WHERE UPPER(status)='COMPLETE'
ORDER BY created_at DESC
LIMIT 10;

--1. keluarkan order_id, status, created_at dari tabel order selain status complete

SELECT
order_id,
status,
created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status != 'Complete'
LIMIT 10;

--menampilkan data yang statusnya cancelled, processing, returned, shipped
SELECT
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status IN ('Cancelled','Processing','Returned','Shipped')
LIMIT 10;

--menampilkan data yang statusnya hanya complete dan processing (cara 1)
SELECT
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status IN ('Complete','Processing')
LIMIT 10;

--menampilkan data yang statusnya hanya complete dan processing (cara 2)
SELECT
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status = 'Complete' OR status='Processing'
LIMIT 10;

--2. keluarin order_id, status, created_at, dan num_of_item dengan kondisi status=Complete dan num_of_item>2
SELECT
  order_id,
  status,
  created_at
  num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE LOWER (status) = 'complete' AND num_of_item > 2
LIMIT 10;

--3. keluarin order_id, status, created_at dimana created_at dari januari 2025 sampai desember 2025 dan status=complete
SELECT
  order_id,
  status,
  created_at,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE
  status = 'Complete'
  AND created_at between '2025-01-01' and '2025-12-31'
LIMIT 10;




