SELECT*FROM fmcg;

SELECT sum(price) FROM fmcg;

SELECT count (DISTINCT product_name) FROM fmcg; --20
SELECT count (DISTINCT trim (product_name)) from fmcg; --11

SELECT * FROM fmcg
WHERE product_name is NULL;
 DELETE FROM fmcg
 WHERE product_name is NULL;

UPDATE fmcg
SET quantity = 1
where quantity = -99;

SELECT*FROM fmcg;

SELECT product_name, price, discount FROM fmcg;

SELECT sum(quantity) FROM fmcg
WHERE trim (product_name) =  'Minyak Goreng';

SELECT *, price * quantity as total_2 FROM fmcg;

-- merapikan spasi berlebihan pada kolom product_name
UPDATE fmcg
SET product_name = TRIM(product_name);

-- Standarisasi Huruf (Case Formatting) pada kolom category
UPDATE fmcg 
SET category = UPPER(SUBSTR(category, 1, 1)) || LOWER(SUBSTR(category, 2));

-- Menghapus Inkonsistensi Nama Channel
UPDATE fmcg
SET channel = 'Online - Toko Oren' 
WHERE channel = 'Toko_Oren_Online';

-- Menghitung Ulang Total Sales ($Total\_Sales = (Price \times Quantity) + Shipping\_Fee)
UPDATE fmcg
SET total_sales = (price * quantity) + shipping_fee;

-- mengisi data kolom total
UPDATE fmcg
SET total = price * quantity;

-- Mengubah koma menjadi titik agar terbaca sebagai angka desimal
UPDATE fmcg
SET discount = (discount * 100) || '%';

-- hapus duplikat
DELETE FROM fmcg
WHERE rowid NOT IN (
    SELECT MIN(rowid)
    FROM fmcg
    GROUP BY 
        sales_date,
        order_id,
        product_name,
        category,
        price,
        quantity,
        total,
        discount,
        shipping_fee,
        total_sales,
        customer_name,
        customer_address,
        channel,
        rating,
        status
);

-- ubah total menjadi INTEGER
SELECT SUM(CAST(total AS INTEGER))
FROM fmcg;

-- ubah total_sales menjadi INTEGER
SELECT SUM(CAST(total_sales AS INTEGER))
FROM fmcg;

-- jmh toko hijau
SELECT COUNT(*) AS jumlah_toko_hijau
FROM fmcg
WHERE channel = 'Online - Toko Hijau';

SELECT COUNT(DISTINCT TRIM(customer_name))
FROM fmcg;

SELECT COUNT(DISTINCT LOWER(TRIM(customer_name)))
FROM fmcg;

SELECT COUNT(DISTINCT LOWER(TRIM(customer_name)))
FROM fmcg;

SELECT 
customer_name,
COUNT(order_id) AS jumlah_transaksi,
SUM(price * quantity) AS total_uang,
SUM(quantity) AS total_barang
FROM fmcg
WHERE customer_name IN ('Putra','Putri')
GROUP BY customer_name;


