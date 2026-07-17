[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/0TF-sG1f)
# Live Code 1 - Set 1

_Live Code 1 ini dibuat guna mengevaluasi pembelajaran pada Hacktiv8 Comprehensive Data Analytics Program khususnya pada konsep SQL._

---

## Objectives

*Live Code 1* ini dibuat dengan tujuan sebagai berikut:

- Mampu melakukan pengambilan data dari SQL.
- Mampu menerapkan query dasar SQL.
- Mampu menerapkan GROUP BY dan ORDER BY.
- Mampu menerapkan kondisional WHERE ketika melakukan query.
- Mampu menerapkan JOIN.

---

## Dataset

**Dataset dapat Anda download pada [URL ini](https://drive.google.com/drive/folders/1J7Xw7edY8CvtHz3QuoYi2Pe9bT-c83Za?usp=sharing).**

1. File : `orders.csv`
    
    Description : Dataset ini berisi informasi mengenai pesanan yang dilakukan oleh seorang customer.

    | Column | Description |
    | --- | --- |
    | `order_id` | Unique identifier for each order. |
    | `user_id` | Identifier for the user who placed the order. |
    | `status` | Status of the order. |
    | `created_at` | Timetamp indicating when the order was created. |
    | `returned_at` | Timestamp indicating when the order was returned. |
    | `shipped_at` | Timestamp indicating when the order was shipped. |
    | `delivery_at` | Timestamp indicating when the order was delivered. |
    | `num_of_item` | Number of items in the order. |

2. File : `order_items.csv`
    
    Description : Dataset ini berisikan informasi yang menghubungkan detail dari barang yang dibeli, seperti nama produk, user yang melakukan pesanan, dll. 

    Catatan : Seorang customer dapat melakukan pemesanan lebih dari 1 barang pada sebuah transaksi. Jika seorang customer membeli 3 buah barang maka :
      - Pada dataset `orders.csv` berisi 1 baris yang menjelaskan transaksi ini dengan column `num_of_item` bernilai `3` (sesuai dengan jumlah barang yang dipesan).
      - Pada dataset `order_items.csv` akan berisi 3 baris berbeda yang menjelaskan mengenai transaksi ini, seperti jenis produk yang dibeli, harga masing-masing produk, user yang melakukan pembelian, dll.

    | Column | Description |
    | --- | --- |
    | `id` | Unique identifier for each order item. |
    | `order_id` | Identifier for the associated order. |
    | `user_id` | Identifier for the user who placed the order. |
    | `product_id` | Identifier for the associated product. |
    | `inventory_item_id` | Identifier for the associated inventory item. |
    | `returned_at` | Timestamp indicating when the order item was returned. |

3. File : `users.csv`
    
    Description : Dataset ini berisikan informasi mengenai user yang menjadi member di platform e-commerce ini. 

    | Column | Description |
    | --- | --- |
    | `id` | Unique identifier for each user. |
    | `first_name` | First name of the user. |
    | `last_name` | Last name of the user. |
    | `email` | Email address of the user. |
    | `age` | Age of the user. |
    | `gender` | Gender of the user. |
    | `city` | City where the user is located. |
    | `country` | Country where the user is located. |
    | `traffic_source` | Source of the traffic leading to the user. |
    | `created_at` | Timestamp indicating when the user account was created. |

4. File : `products.csv`
    
    Description : Dataset ini berisikan informasi mengenai produk yang dijual.

    | Column | Description |
    | --- | --- |
    | `id` | Unique identifier for each product. |
    | `cost` | Cost of the product. |
    | `category` | Category to which the product belongs. |
    | `name` | Name of the product. |
    | `brand` | Brand of the product. |
    | `retail_price` | Retail price of the product. |
    | `department` | Department to which the product belongs. |
    | `sku` | Stock Keeping Unit (SKU) of the product. |
    | `distribution_center_id` | Identifier for the distribution center associated with the product. |

---

## Problem

Anda adalah seorang Data Analyst di sebuah perusahaan e-commerce bernama **Berlian Commerce**. E-commerce ini menawarkan produk mengenai pakaian dan aksesoris pria dan wanita dari berbagai merek ternama. Suatu ketika terdapat investor baru yang menjadi pemilik dengan kepemilikan terbesar di perusahaan ini. Anda diminta oleh sang investor untuk menyajikan data yang ia butuhkan. Anda dapat menggunakan sintaks SQL untuk menjawab kebutuhannya.

1. Sang investor ingin mengetahui data yang berisi jumlah transaksi per hari selama Berlian Commerce beroperasi terlepas dari status akhir pesanannya. Urutkan data yang Anda tampilkan dari tanggal terlampau hingga tanggal terkini agar dapat diketahui kinerja perusahaan dari awal berdiri.

2. Dari data yang Anda sajikan sebelumnya, diketahui bahwa tahun 2023 merupakan tahun dengan jumlah pesanan terbanyak. Sang investor ingin mengetahui status pesanan beserta jumlahnya selama tahun 2023. Urutkan dari status pesanan terbanyak hingga terendah agar dapat diketahui kondisi akhir dari semua pesanan secara umum.

3. Sang investor ingin mengetahui lebih dalam mengenai keunikan tahun 2023 ini. Oleh karena itu, ia ingin membandingkan jumlah pesanan dari tahun 2023 hingga 2 tahun ke belakang. Tampilkan daftar 5 bulan dimana jumlah pesanan terbanyak terjadi selama tahun 2021 hingga 2023.

4. Untuk mengetahui kinerja awal pesanan di tahun 2023, Anda diminta untuk menampilkan daftar negara mana saja dimana pesanan terjadi di 7 hari pertama namun memiliki status akhir dikembalikan (`Returned`).

5. Pada tahun 2023, tampilkan 30 customer yang membeli barang dengan total pengeluaran terbesar. Petunjuk : 
    - Dari masing-masing customer, tampilkan :
      + `id`
      + `first_name`
      + `last_name`
      + `email`
      + total pesanan yang dilakukan
      + total barang yang dibeli (1 pesanan dapat membeli hanya 1 barang saja atau beberapa barang sekaligus)
      + total uang yang dikeluarkan
    - Lakukan pengurutan dari customer dengan total uang yang dikeluarkan terbesar hingga terkecil. 
    - Pastikan Anda hanya melakukan kalkulasi dimana status akhir pesanan tidak bersifat `Cancelled` atau `Returned`.

6. Menjelang akhir tahun 2023, sang investor ingin mengetahui brand apa yang paling banyak dibeli oleh wanita selama bulan Desember 2023 ? Petunjuk : 
    - Berikan Top 1-nya saja.
    - Tampilkan brand beserta jumlah total pesanannya.

7. Salah satu hal yang utama pada transaksi pembelian online adalah seberapa cepat suatu barang dapat sampai ditangan customer. Hal ini perlu dilakukan untuk mengetahui seberapa efisien perusahaan menangani suatu transaksi. Lakukan analisa terhadap hal ini untuk transaksi yang dibuat pada periode semester pertama 2024. Petunjuk : 
    - Tampilkan data mengenai : 
        + Rata-rata durasi permintaan barang (selisih hari dari `created_at` hingga `shipped_at`).
        + Rata-rata durasi pengiriman barang (selisih hari dari `shipped_at` ke `delivered_at`)
    - Tampilkan kedua hal diatas dalam 1 sintaks SQL yang sama.
    - Lakukan pada periode waktu semester pertama 2024.
    - Pastikan hanya dilakukan terhadap data transaksi yang sepenuhnya telah selesai (`Complete`).

8. Sang investor ingin mengetahui nilai pendapatan bersih yang diperoleh Berlian Commerce per tahunnya beserta informasi mengenai jumlah produk yang terjual.
   Hint :
   - Besaran pendapatan bersih merupakan 10% dari profit kotor dari setiap transaksinya.
   - Profit kotor yang didapatkan dihitung dari selisih `retail_price` dengan `cost` dari transaksi berstatus `Complete`.
   - Urutkan dari tahun terlampau hingga terkini.
   - Tampilkan data mengenai :
      + tahun 
      + total profit kotor
      + total pendapatan bersih
      + total pemesanan
      + total item terjual

---

## Instructions

1. Live Code ini dikerjakan dalam format ***.sql***.

2. Isi file harus mengikuti format dibawah ini :
    - Perkenalan
      Student harus menuliskan nama dan batch pada awal file.
    - Jawaban
        + Jawaban ditulis secara berurutan berdasarkan nomor. 
        + Setiap menjawab soal dengan query, akhiri dengan karakter `;` untuk mengakhiri suatu query.
        + Tambahkan keterangan nomor soal sebelum jawaban dengan comment.
    - Contoh bentuk isi file : 
        ```sql
        /*
        P0LC1
        Nama : Fahmi
        Batch : CODA-001-RMT
        */

        --Nomor 1
        SELECT * FROM table_x;

        --Nomor 2
        SELECT DISTINCT(row) FROM table_x as t;
        ```

3. Pada Live Code ini, Anda akan menggunakan dataset yang harus Anda masukkan ke dalam PostgreSQL Anda. Petunjuk : 
    1. Buka file `ddl.sql` yang ada pada repository ini.
    2. Salin sintaks yang ada di file `ddl.sql` ke dalam PgAdmin. Lalu jalankan sintaksnya.
    3. Pada tahap ini, seharusnya akan terbentuk 4 buah table yaitu `orders`, `order_items`, `users`, dan `products`.
    4. Table yang terbentuk belum memiliki data didalamnya.
    5. Download dataset yang dijelaskan pada bagian `Dataset` diatas.
    6. Masukkan data ini ke dalam PostgreSQL seperti yang sudah diajarkan pada lecture sebelumnya.
        - Anda dapat menggunakan sintaks yang berada pada file `dml.sql` yang ada pada repository ini.
        - Pastikan untuk terlebih dahulu menuliskan path (bagian `FROM`) sebelum Anda menjalankan sintaks ini.
    7. Anda tidak perlu mengupload dataset ke dalam repository tugas.

---

## Submission

- Simpan assignment Live Code 1 ini dengan format : `CODA_P0LC1_<nama-student>.sql`. Misal : `CODA_P0LC1_fahmi_iman.sql`.

- Push Assignment yang telah Anda buat ke repository tugas GitHub Classroom Anda.

- Contoh bentuk repository :
  ```
  P0-LC1-Set-1/fahmi-iman
  |
  ├── ddl.sql
  ├── dml.sql
  ├── CODA_P0LC1_fahmi_iman.sql
  └── README.md

---

## Rubrics

| Rubric | Description | Score |
| --- | --- | --- |
| Ketepatan Queries | Penulisan query yang tepat dan menghasilkan output yang sesuai dengan pertanyaan yang diberikan | 24 pts (3 each) |
| Runs Perfectly | Tidak ada error ketika menjalankan file `.sql` | 5 pts |
| Readability | Penulisan query dalam file `.sql` sesuai dengan ketentuan | 5 pts |

---

```
Total Points : 34
```