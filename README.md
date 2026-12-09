# Boukings — Workspace Vendor Wedding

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

## Sinkron Laptop & HP (Login Google)
1. Supabase > SQL Editor: jalankan `supabase/sync_setup.sql`.
2. Supabase > Authentication > Providers > **Google**: aktifkan, isi Client ID & Secret dari Google Cloud Console (OAuth client tipe Web). Authorized redirect URI di Google = `https://<project>.supabase.co/auth/v1/callback`.
3. Supabase > Authentication > URL Configuration: Site URL = domain Vercel Anda; Redirect URLs tambahkan `https://<domain-anda>/workspace.html` (dan `http://localhost:3000/workspace.html` untuk lokal).
4. Vercel > Environment Variables: `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`, lalu **Redeploy**.
5. Login pertama kali di perangkat yang datanya paling lengkap (data itu menjadi data awal cloud). Perangkat lain tinggal "Masuk dengan Google" dengan Gmail yang sama.

Catatan penting:
- Workspace sekarang tidak lagi dibuka otomatis saat halaman pertama kali dibuka; pengguna harus login.
- Jika Supabase sudah terkonfigurasi, login email/password lokal tidak dipakai sebagai fallback diam-diam. Gunakan Google atau kredensial Supabase agar data tidak tertinggal di localStorage.
- Endpoint `/api/send-booking-email` belum mengirim email sungguhan. Integrasikan Resend/SMTP sebelum menampilkan fitur email sebagai terkirim.

## Link Publik Klien & Tim (tanpa login)
1. Setelah `sync_setup.sql`, jalankan juga `supabase/public_setup.sql` di Supabase SQL Editor.
2. Login Google di dashboard, lalu buka menu Booking / Portofolio / Tim: tombol "Buka ..." akan membuka link asli yang dilihat klien. Salin link itu untuk dibagikan.
3. Booking dari klien masuk ke dashboard berstatus "Menunggu Konfirmasi" (harga dihitung ulang dari paket Anda). Klien konfirmasi dan bayar DP lewat WhatsApp admin (tidak ada upload bukti transfer).
4. Portal klien: buka detail booking, "Buka / Bagikan Portal Privat Klien", "Buat Link Portal Klien", lalu kirim via WhatsApp.
5. Kiriman baru hanya diproses saat dashboard terbuka & login; yang belum diproses menunggu di Supabase.


## Konfigurasi Supabase Boukings

Production menggunakan project Supabase `pqbtuvpzocgtedwhvzxs`. Aktifkan Google Provider dengan callback `https://pqbtuvpzocgtedwhvzxs.supabase.co/auth/v1/callback` dan URL aplikasi `https://boukings.vercel.app`.
