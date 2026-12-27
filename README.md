# Ruang Baca

Arsip pribadi fanfic AO3 dengan Supabase untuk login dan penyimpanan lintas perangkat.

Situs tersedia di [Ruang Baca](https://syalfaa.github.io/ruang-baca-ao3/).

## Fitur

- Simpan link, judul, pairing, catatan, dan penanda favorit.
- Cari arsip dan pilih tema terang atau gelap.
- Buat dan hapus koleksi. Setiap fanfic dapat masuk ke satu koleksi atau dibiarkan tanpa koleksi.
- Menghapus koleksi tidak menghapus fanfic di dalamnya.
- Unduh atau impor cadangan JSON. Ekspor CSV juga tersedia.

## Mengaktifkan koleksi di Supabase

Untuk proyek yang sudah memiliki tabel `fanfics` dan aturan aksesnya, jalankan [collections.sql](supabase/collections.sql) sekali melalui **SQL Editor** di proyek Supabase yang sama.

1. Buka file `supabase/collections.sql` di GitHub, pilih **Raw**, lalu salin seluruh isinya.
2. Buka **Supabase → proyek Ruang Baca → SQL Editor → New query**.
3. Tempel SQL dan tekan **Run**. Setelah muncul pesan berhasil, muat ulang Ruang Baca.

SQL menambahkan tabel koleksi dan kolom opsional pada fanfic. Arsip lama tetap tersedia tanpa koleksi. Fitur rating tidak lagi ditampilkan atau ditulis oleh aplikasi. Kolom rating lama tetap ada di database.
