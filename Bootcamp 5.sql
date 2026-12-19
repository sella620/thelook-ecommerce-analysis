--Penggunaan WHEN THEN berfungsi untuk mengganti kata atau tulisan. dan harus diakhiri END. Ketika ada status selain yang ada di WHEN THEN maka kategori lain masuk ke status lain.
SELECT
order_id,
status,
CASE
WHEN status ='Complete' THEN 'Selesai'
WHEN status ='Shipped' THEN 'Dikirim'
WHEN status ='Processing' THEN 'Diproses'
WHEN status = 'Cancelled' THEN 'Dibatalkan'
WHEN status ='Returned' THEN 'Dikembalikan'
ELSE 'Status Lain'
END AS status_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

--DISTINCT digunakan untuk melihat data 
select 
  DISTINCT
  status,
  case  
  when status = 'complete' then 'Selesai'
  when status = 'shipped' then 'Dikirim'
  -- when status = 'Processing' then 'Diproses'
  -- when status = 'Cancelled' then 'Dibatalkan'
  -- when status = 'Returned' then 'Dikembalikan'
  else 'Status lain'
  end as status_category
FROM `bigquery-public-data.thelook_ecommerce.orders`

--Penggunaan CASE WHEN dengan kondisi angka 
SELECT
order_id,
num_of_item,
CASE
WHEN num_of_item <= 2 THEN 'Sedikit'
WHEN num_of_item <= 4 THEN 'Sedang'
ELSE 'Banyak'
END AS item_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;


SELECT
order_id,
status,
num_of_item,
CASE
WHEN status ='Complete' AND num_of_item >= 3 THEN 'Complete - Banyak Item'
WHEN status ='Complete' THEN 'Complete - Sedikit Item'
ELSE 'Status Lain'
END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

--Melihat status, num_of_item, dan order category ada apa saja maka pakai DISTINCT
SELECT
DISTINCT
--order_id,
status,
num_of_item,
CASE
WHEN status ='Complete' AND num_of_item >= 3 THEN 'Complete - Banyak Item'
WHEN status ='Complete' THEN 'Complete - Sedikit Item'
ELSE 'Status Lain'
END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders`;
--LIMIT 10;

--Cara lain
SELECT
  -- order_id,
  DISTINCT
  status, 
  num_of_item,
  CASE
  WHEN status = 'Complete' AND num_of_item >=3 THEN 'Complete-Banyak Item'
  WHEN status = 'Complete' AND num_of_item <3 THEN 'Complete-Sedikit Item'
  ELSE 'Status Lain'
  END AS order_category 
FROM `bigquery-public-data.thelook_ecommerce.orders`;

SELECT
DISTINCT
--order_id,
status,
num_of_item,
CASE
WHEN status ='Complete' AND num_of_item >= 3 THEN 'Complete - Banyak Item'
WHEN status ='Complete' THEN 'Complete - Sedikit Item'
ELSE 'Status Lain'
END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
--LIMIT 10;

SELECT
order_id,
status,
CASE
WHEN status ='Complete' OR status ='Shipped' THEN 'Order Selesai/Dikirim'
WHEN status = 'Cancelled' OR status = 'Returned' THEN 'Order Bermasalah'
ELSE 'Dalam Proses'
END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders`;

--Penggunaan JOIN ada 3 yaitu LEFT JOIN, RIGHT JOIN, dan INNER JOIN
--LEFT JOIN artinya menggabungkan tabel berdasarkan informasi di sebelah kiri
--INNER JOIN artinya menggabungkan tabel yang hanya memuat 2 informasi yang sama dalam tiap tabel. dikasih inisial o yang menggambarkan diambil dari tabel o. inisialnya bebas. 
SELECT
o.order_id,
o.status,
o.created_at,
u.first_name,
u.last_name
FROM `bigquery-public-data.thelook_ecommerce.orders`o
INNER JOIN `bigquery-public-data.thelook_ecommerce.users`u
ON o.user_id = u.id
LIMIT 5;
