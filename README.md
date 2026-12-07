# SMARTChoice

Dashboard sistem pendukung keputusan pemilihan smartphone dengan React, TypeScript, Vite, dan Supabase.

## Menjalankan aplikasi

```sh
npm install
npm run dev
```

Tanpa konfigurasi Supabase, aplikasi berjalan dengan data demo dan menyimpan perubahan di browser.

## Menghubungkan Supabase

1. Salin `.env.example` menjadi `.env.local`.
2. Isi `VITE_SUPABASE_URL` dan `VITE_SUPABASE_ANON_KEY` dari pengaturan proyek Supabase.
3. Jalankan `supabase/schema.sql` melalui SQL Editor Supabase.
4. Jalankan ulang server Vite.

Skema saat ini memberi akses CRUD publik untuk memudahkan demo. Ganti kebijakan RLS dengan kebijakan berbasis autentikasi sebelum digunakan secara publik.

## Perhitungan SMART

Bobot awal mengikuti makalah: Harga 35% (cost), RAM 20%, Kamera 15%, Baterai 15%, dan Penyimpanan 15% (benefit). Utilitas cost dan benefit dihitung menggunakan normalisasi min–max pada alternatif yang tersedia. Bobot yang diedit dinormalisasi terhadap total bobot ketika skor dihitung.

Data awal adalah contoh demo yang dapat diubah melalui CRUD. Untuk mereproduksi hasil angka makalah, masukkan dataset lengkap 15 alternatif yang digunakan penelitian.
