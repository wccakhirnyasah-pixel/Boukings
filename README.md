# Akhirnya Sah! — Wedding Content Creator Workspace

Aplikasi manajemen bisnis Wedding Content Creator dengan tema warna dominan **#112250** dan teks putih, siap di-deploy ke **Vercel**.

## Fitur Terhubung
1. **Dashboard** — KPI periode, Kas Masuk Bersih, Uang Keluar, Grafik Pengeluaran, Paket Terlaris, Checklist Mulai Cepat, Agenda Mendatang.
2. **Booking & Klien** — Form booking lengkap (CPW/CPP, tanggal, jam, venue, vendor, paket, add-on, skema DP/Full), Link Khusus Klien, Detail Booking 6-tahap, Portal Privat Klien.
3. **Jadwal** — Kalender bulanan & daftar acara, Link Jadwal Publik, serta **Integrasi Google Calendar** (1-klik Tambah ke Google Calendar & ekspor `.ics` + endpoint `/api/google-calendar`).
4. **Konten & Deliverable** — Manajemen status video/reels, tautan Google Drive/Dropbox, dan delegasi ke Tim.
5. **Invoice & Pembayaran** — Pembuatan invoice otomatis/manual, cetak PDF, WhatsApp tagihan, catat pembayaran manual (DP/Partial/Lunas).
6. **Pengeluaran, Rating Klien, Paket & Add-on, Portofolio & Inquiry, Laporan Bisnis (Ekspor CSV), Tim, Panduan & FAQ, Profile, Pengaturan**.

## Cara Deploy ke Vercel
1. Upload folder ini ke repository GitHub Anda.
2. Buka [vercel.com](https://vercel.com) -> **Add New Project** -> pilih repository tersebut -> klik **Deploy**.
3. (Opsional) Jika ingin database permanen antar perangkat: buat project gratis di **Supabase**, jalankan `supabase/schema.sql`, lalu isi `NEXT_PUBLIC_SUPABASE_URL` dan `NEXT_PUBLIC_SUPABASE_ANON_KEY` di Environment Variables Vercel.
