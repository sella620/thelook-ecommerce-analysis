--Keluarkan order_id, status, num_of_item, created at dari tabel orders yang statusnya selain complete
SELECT
  order_id,
  status,
  num_of_item,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status <>'Complete'
--kalo ada kalimat selain bisa gunakan "<>" atau "!="

SELECT
  status,
  COUNT(*) AS total_orders,
  SUM(num_of_item) AS total_item,
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY status
HAVING COUNT (*)> 100
ORDER BY total_orders DESC;

--Ambil Order >50.000
SELECT
  status,
  COUNT(*) AS total_orders,
  SUM(num_of_item) AS total_items
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY status
HAVING SUM(num_of_item) > 50000
ORDER BY total_items DESC;

--Ambil total item>20000 dan status selain complete
SELECT
  status,
  COUNT(*) AS total_orders,
  SUM(num_of_item) AS total_items
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status !='Complete'
GROUP BY status
HAVING SUM(num_of_item) > 20000
ORDER BY total_items DESC;

--Ambil total item > 15000 dengan period data (created_at) selama tahun 2026
SELECT
  status,
  COUNT(*) AS total_orders,
  SUM(num_of_item) AS total_items
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status !='Complete' AND created_at BETWEEN '2026-01-01' AND '2026-12-31'
GROUP BY status
HAVING SUM(num_of_item) > 15000
ORDER BY total_items DESC;

--Penggunaan IN (untuk memasukkan data tertentu)
SELECT
order_id,
status,
num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status IN ('Complete','Shipped');

--Penggunaan NOT IN (untuk mengecualikan data tertentu)
SELECT
order_id,
status,
num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status NOT IN ('Cancelled');


--Ambil yang statusnya cancelled dan complete tapi selain gender female (F)
SELECT
order_id,
gender,
status,
num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status IN ('Cancelled','Complete')
AND gender NOT IN ('F');

--Penggunaan BETWEEN (untuk memunculkan periode waktu tertentu dalam range/rentang waktu, konsepnya sama seperti IN tapi kalo IN hanya mengambil data sesuai yang ditulis saja)
SELECT
order_id,
created_at,
num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2026-01-01' AND '2026-12-31';

--Penggunaan NOT BETWEEN (tidak memunculkan periode waktu tertentu, konsepnya sama seperti NOT IN)
SELECT
order_id,
created_at,
num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at NOT BETWEEN '2026-01-01' AND '2026-12-31';

--Ambil num_of_item range 1 sampai 3
SELECT
order_id, 
created_at, 
num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE num_of_item BETWEEN 1 AND 3;

--Ambil num_of_item selain range 2 sampai 4
SELECT
order_id, 
created_at, 
num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE num_of_item NOT BETWEEN 2 AND 4;

--Penggunaan query LIKE berfungsi untuk mencari data yang mengandung kata didalamnya seperti shirts baik diawal maupun diakhir. Jadi fungsi query LIKE sama seperti find 
--LOWER itu digunakan untuk huruf kecil semua, UPPER untuk huruf kapital. ketika dituliskan LOWER atau UPPER maka search akan mudah dicari dan tidak terpengaruh dengan tulisan yang sama persis dengan penulisan di data.
SELECT
id, 
name
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE LOWER (name) LIKE '%shirts%'

--Penggunaan query LIKE berfungsi untuk mencari data yang mengandung kata yang diawali shirts dan diakhiri kata yang lain
SELECT
id, 
name
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE LOWER (name) LIKE 'shirts%'

--Penggunaan query LIKE berfungsi untuk mencari data yang mengandung kata yang diawali kata lain dan diakhiri shirts 
SELECT
id, 
name
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE LOWER (name) LIKE '%shirts';

--Penggunaan query LIKE berfungsi untuk mencari data yang mengandung kata yang diawali kata lain dan diakhiri dress
SELECT
id, 
name
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE LOWER (name) LIKE '%dress';

--Penggunaan query IS NULL dan IS NOT NULL berfungsi untuk memfilter data berdasarkan ada atau tidaknya nilai (NULL). --IS NULL digunakan ketika data tidak memiliki nilai (NULL)
SELECT
order_id,
shipped_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE shipped_at IS NULL;

--IS NOT NULL digunakan ketika data memiliki nilai (tidak NULL)
SELECT
order_id,
shipped_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE shipped_at IS NOT NULL;

--Query AND digunakan untuk menggabungkan 2 kondisi
SELECT
order_id,
status,
num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status ='Complete';

--Query OR digunakan untuk mengembalikan data jika salah satu data terpenuhi
SELECT
order_id,
status,
num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status = 'Cancelled' OR status = 'Returned';

--Query NOT digunakan untuk membalikkan kondisi pada WHERE. WHERE NOT untuk pengecualian 1 kondisi sedangkan WHERE kondisi NOT IN untuk lebih dari satu kondisi seperti WHERE status NOT IN ('Complete','Shipped')
SELECT
order_id,
status,
num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE NOT status ='Complete';

--Query NOT digunakan untuk membalikkan kondisi pada WHERE
SELECT
order_id,
status,
num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status NOT IN ('Complete','Shipped');

--LATIHAN--
---1. Tampilkan seluruh order dengan status Complete atau Shipped
--Cara 1
SELECT
order_id,
status
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status = 'Complete' OR status = 'Shipped';

--Cara 2
SELECT
order_id,
status
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status IN ('Complete','Shipped');

---2. Tampilkan order yang dibuat pada periode 1 - 31 Januari 2026
SELECT
order_id,
status,
created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2026-01-01' AND '2026-01-31';

---3. Tampilkan ringkasan jumlah order per status, hanya status dengan dengan jumlah order lebih dari 1.000
SELECT
status
COUNT(*) AS total_order
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY status
HAVING COUNT (*) >1000 
ORDER BY total_order DESC;

---4. Tampilkan order yang belum dikirim (shipped_at) masih NULL
SELECT*
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE shipped_at IS NULL;

---5. Tampilkan order dengan total item (num_of_item) lebih dari 3 dan status bukan Cancelled
SELECT
order_id,
status,
num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status != 'Cancelled' AND num_of_item > 3; 

