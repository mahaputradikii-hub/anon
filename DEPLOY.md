# Panduan Deploy Production — LinguaChat

Arsitektur LinguaChat terdiri dari dua bagian terpisah:
- **Backend (`/server`)**: Express + Socket.io (in-memory matchmaking queue).
- **Frontend (`/client`)**: Next.js 14 App Router + Tailwind CSS.

> **Penting:** Sebelum push ke GitHub, file `.env` dan `.env.local` sudah otomatis diabaikan oleh `.gitignore`. Jangan memasukkan credential/secret asli ke repository publik.

---

## 1. Deploy Backend (`/server`) ke Render atau Railway

### Opsi A: Menggunakan Render Blueprint (`render.yaml`)
1. Push folder `linguachat/` ke repository GitHub.
2. Buka dashboard Render → **New → Blueprint**, pilih repository tersebut.
3. Render akan membaca file `render.yaml` di root proyek.
4. Isi environment variable **`CLIENT_ORIGIN`** dengan URL production frontend Vercel (tanpa trailing slash `/`), misalnya:
   ```
   https://linguachat-kamu.vercel.app
   ```
5. Tunggu hingga build selesai dan salin URL publik HTTPS backend (contoh: `https://linguachat-server.onrender.com`).

### Opsi B: Setup Manual di Render / Railway
Buat layanan **Web Service** baru dengan pengaturan:
- **Root Directory:** `server`
- **Build Command:** `npm install`
- **Start Command:** `npm start`
- **Health Check Path:** `/health`
- **Environment Variables:**
  - `NODE_ENV=production`
  - `PORT=4000` (atau biarkan platform menetapkan otomatis)
  - `CLIENT_ORIGIN=https://linguachat-kamu.vercel.app` (bisa dipisah koma jika ada beberapa origin)

Verifikasi backend aktif dengan membuka `https://url-backend-kamu/health`.

---

## 2. Deploy Frontend (`/client`) ke Vercel

1. Di Vercel, klik **Add New → Project** dan pilih repository GitHub yang sama.
2. Atur konfigurasi build:
   - **Root Directory:** `client`
   - **Framework Preset:** `Next.js`
3. Tambahkan Environment Variable:
   - `NEXT_PUBLIC_SOCKET_URL=https://url-backend-kamu.onrender.com`
4. Klik **Deploy**.
5. Setelah domain Vercel aktif, pastikan URL persisnya (tanpa `/` di akhir) sudah diisi pada `CLIENT_ORIGIN` di backend, lalu restart/redeploy backend agar CORS menerima koneksi WebSocket.

---

## 3. Uji Fitur Media (Kamera & Voice Note) di Ponsel

Browser modern (Chrome Android, Safari iOS) mewajibkan **HTTPS** agar fitur berikut berjalan:
- `navigator.mediaDevices.getUserMedia` + `MediaRecorder API` (Voice Notes)
- Kamera langsung (`capture="environment"`)

Pada URL production Vercel (`https://...`), kedua fitur tersebut langsung bekerja. Jika ingin menguji dari HP ke laptop lokal, gunakan tunnel HTTPS sementara (seperti Cloudflare Tunnel atau ngrok).

---

## 4. Catatan Skala Trafik & Multi-Instance

- Secara default, antrean matchmaking in-memory (`Map`) bekerja optimal pada **1 instance** server tanpa biaya database.
- Jika trafik berkembang hingga membutuhkan horizontal scaling (lebih dari 1 instance backend), tambahkan:
  1. **`@socket.io/redis-adapter`** agar broadcast event antar instance tersinkronisasi.
  2. Pindahkan state antrean sementara ke **Redis** (mis. Redis Lists/Sorted Sets dengan TTL pendek) dengan tetap tidak menyimpan riwayat chat maupun file media secara permanen.
