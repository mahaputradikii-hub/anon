# LinguaChat — Anonymous Chat Real-Time (WhatsApp Style)

Aplikasi web **Anonymous Chat** real-time tanpa login dengan antarmuka bergaya WhatsApp, matchmaking lintas negara (`Khusus Indonesia`, `Random Global`, dan `Pilih Negara Tujuan`), kirim foto terkompresi dengan blur keamanan otomatis, serta Voice Note (`MediaRecorder API`).

---

## Fitur Utama

1. **Lobby & Matchmaking Cepat (Mobile-First, Dark/Light Mode)**
   - Nama samaran opsional (otomatis menjadi `Anonim` jika dikosongkan) dan pilihan avatar emoji.
   - 3 mode pencocokan: **Khusus Indonesia**, **Random Global**, dan **Pilih Negara Tujuan** (modal searchable dengan bendera emoji & kode ISO).
   - Deteksi negara otomatis (via header geo server / fallback timezone & locale browser) yang bisa diubah manual lewat *Negara Saya*.
   - Persetujuan aturan komunitas & privasi serta opsi filter kata kasar (`profanityFilter`).
2. **Ruang Chat Bergaya WhatsApp (Mobile & Desktop)**
   - Header: tombol kembali/akhiri sesi, avatar anonim, label negara (bendera + nama negara), indikator real-time (`Online`, `Mengetik...`, `Merekam suara...`, `Terputus`), serta aksi cepat **Next/Skip**, **Mute**, **Report**, **Filter Kata Kasar**, **Dark/Light Mode**, dan **Akhiri Sesi**.
   - Area pesan dengan pola doodle samar khas WhatsApp (Light & Dark mode), pemisah tanggal & status sistem, bubble hijau lembut/putih-abu gelap lengkap dengan timestamp dan centang terkirim/terbaca.
   - Input bar dengan Emoji Picker, lampiran galeri/kamera, textarea auto-expand, serta tombol kanan otomatis (**Mikrofon** saat kosong, **Kirim** saat ada teks).
3. **Kirim Foto Aman**
   - Pilih dari galeri atau langsung kamera (`capture="environment"` di mobile).
   - Layar **Preview Foto** sebelum dikirim dengan info rasio kompresi + caption opsional.
   - Kompresi otomatis di sisi client menggunakan **Canvas API** agar ringan dan cepat terkirim.
   - **Blur keamanan otomatis** (*Ketuk untuk melihat foto*) untuk foto masuk + tombol sembunyikan ulang & lightbox zoom layar penuh.
4. **Voice Notes (VN)**
   - Menggunakan **`MediaRecorder API`** bawaan browser (desktop & mobile) dengan penanganan izin/error ramah.
   - Indikator sedang merekam (titik merah berkedip, timer durasi berjalan, tombol **Batal/Hapus**, dan **Kirim**).
   - Indikator real-time *"Sedang merekam suara..."* ke lawan bicara.
   - Pemutar audio bergaya WhatsApp: Play/Pause, waveform interaktif (seek), durasi, dan pengatur kecepatan (`1x`, `1.5x`, `2x`).
5. **Keamanan, Privasi & Alur Sesi**
   - Tanpa akun/registrasi dan tanpa database riwayat chat permanen (relay murni in-memory).
   - Pesan, foto, dan voice note otomatis dihapus saat kedua pihak mengakhiri sesi, menekan Next, atau disconnect.
   - Fitur **Report** (hanya menyimpan metadata alasan & kode negara, bukan isi pesan/media), **filter kata kasar** dasar (ID & EN), rate limiting dasar, dan notifikasi suara ringan (Web Audio API) yang bisa di-mute.

---

## Struktur Folder Proyek Lengkap

```text
linguachat/
├── .gitignore
├── package.json                     # Helper scripts root (install:all, dev:server, dev:client)
├── README.md                        # Dokumentasi lengkap, setup lokal & referensi event
├── DEPLOY.md                        # Panduan deploy Render / Railway / Vercel & scaling Redis
├── render.yaml                      # Blueprint konfigurasi backend untuk Render
├── start-dev.sh                     # Skrip jalankan lokal sekali perintah (macOS / Linux)
├── start-dev.bat                    # Skrip jalankan lokal sekali perintah (Windows)
│
├── server/
│   ├── package.json
│   ├── .env                         # Konfigurasi lokal siap pakai (diabaikan .gitignore)
│   ├── .env.example                 # Template environment variables backend
│   └── src/
│       ├── profanityFilter.js       # Filter kata kasar dasar (ID & EN) per preferensi penerima
│       ├── matchmaking.js           # In-memory queue manager (id_only, global, byCountry)
│       └── server.js                # Server Express + Socket.io, validasi payload, rate limit & report log
│
└── client/
    ├── package.json
    ├── next.config.mjs
    ├── next-env.d.ts
    ├── vercel.json                  # Konfigurasi framework Next.js untuk Vercel
    ├── tailwind.config.js
    ├── postcss.config.js
    ├── tsconfig.json
    ├── .env.local                   # Konfigurasi lokal siap pakai (diabaikan .gitignore)
    ├── .env.example                 # Template environment variables frontend
    └── src/
        ├── app/
        │   ├── icon.svg             # Favicon SVG LinguaChat
        │   ├── globals.css          # Tailwind, wallpaper pola WhatsApp (Light/Dark), animasi & scrollbar
        │   ├── layout.tsx           # Root layout, metadata, font Inter
        │   └── page.tsx             # Orkestrator Lobby, Searching, ChatRoom & lifecycle Socket.io
        ├── types/
        │   └── chat.ts              # Definisi tipe TypeScript menyeluruh
        ├── lib/
        │   ├── countries.ts         # Daftar negara searchable + bendera emoji + deteksi negara otomatis
        │   ├── mediaUtils.ts        # Kompresi foto Canvas API, audio helper & Web Audio notification sound
        │   └── socket.ts            # Singleton Socket.io client
        └── components/
            ├── Lobby.tsx            # Lobby mobile-first, Dark/Light mode, avatar, 3 mode matchmaking & persetujuan
            ├── CountryPickerModal.tsx # Modal pencarian negara dengan bendera & kode ISO
            ├── ChatRoom.tsx         # Ruang chat WhatsApp lengkap (Header, Area Pesan, Emoji, Kamera, Voice Note)
            ├── MessageBubble.tsx    # Bubble kanan/kiri, ekor WA, centang biru, blur foto & player VN
            ├── VoiceNotePlayer.tsx  # Player audio bergaya WA (Play/Pause, waveform seek, 1x/1.5x/2x)
            ├── PhotoPreviewModal.tsx # Layar preview foto + info kompresi + caption opsional
            ├── LightboxModal.tsx    # Penampil foto layar penuh (zoom modal)
            └── ReportModal.tsx      # Modal laporan pelanggaran + opsi auto-skip
```

---

## Persyaratan Awal

- **Node.js** versi `18.0.0` atau lebih baru
- **npm** (bawaan Node.js)

---

## Cara Instalasi & Menjalankan Secara Lokal

### Opsi A — Manual (2 Terminal)

#### 1. Backend (`/server`)
```bash
cd server
npm install
# File .env lokal sudah disertakan; jika belum ada, salin dari template:
# cp .env.example .env
npm run dev
```
Cek health endpoint di `http://localhost:4000/health`.

#### 2. Frontend (`/client`)
Buka terminal baru:
```bash
cd client
npm install
# File .env.local lokal sudah disertakan; jika belum ada, salin dari template:
# cp .env.example .env.local
npm run dev
```
Buka `http://localhost:3000`.

### Opsi B — Menggunakan Helper Script Root
Dari folder `linguachat/`:
```bash
npm run install:all
```
Lalu jalankan:
- **macOS / Linux:** `chmod +x start-dev.sh && ./start-dev.sh`
- **Windows:** klik dua kali `start-dev.bat` (atau jalankan `start-dev.bat` di CMD).

---

## Daftar Uji Lokal (2 Tab / Incognito)

Buka `http://localhost:3000` di **2 tab berbeda** (atau 1 jendela normal + 1 Incognito):
- [ ] **Matchmaking:** Uji `Khusus Indonesia`, `Random Global`, dan `Pilih Negara Tujuan` (ubah *Negara Saya* di salah satu tab menjadi Jepang `JP`, lalu cari `JP` dari tab lain).
- [ ] **Real-time Status & Centang:** Pastikan muncul indikator `Mengetik...`, `Merekam suara...`, dan centang ganda abu-abu berubah menjadi biru saat pesan terbaca.
- [ ] **Foto Aman:** Unggah foto -> cek rasio kompresi di layar preview -> kirim dengan caption -> pastikan foto diterima dalam keadaan blur (*Ketuk untuk melihat foto*) dan bisa dibuka ke Lightbox.
- [ ] **Voice Note:** Rekam suara -> pastikan timer berjalan dan lawan melihat `Sedang merekam suara...` -> kirim -> uji Play/Pause, seek waveform, dan kecepatan `1x / 1.5x / 2x`.
- [ ] **Sesi & Keamanan:** Uji tombol **Next**, **Akhiri Sesi**, **Report**, toggle **Filter Kata Kasar**, **Mute Suara**, dan **Dark/Light Mode**.

> **Catatan uji di HP:** `MediaRecorder API` (mikrofon) dan kamera mobile hanya diizinkan browser pada `http://localhost` atau **HTTPS**. Untuk pengujian langsung dari HP ke komputer lokal, gunakan tunnel HTTPS sementara seperti Cloudflare Tunnel atau ngrok.

---

## Ringkasan Event Socket.io

### Client → Server
| Event | Deskripsi |
| --- | --- |
| `queue:join` | Masuk antrean matchmaking (`nickname`, `avatar`, `countryCode`, `mode`, `targetCountry`, `profanityFilter`) |
| `queue:cancel` | Membatalkan pencarian di antrean |
| `preferences:update` | Memperbarui preferensi `profanityFilter` secara langsung |
| `activity:update` | Mengirim status `idle`, `typing`, atau `recording` |
| `message:send` | Mengirim pesan `text`, `image` (JPEG base64 terkompresi), atau `audio` (base64 + durasi + waveform) |
| `message:read` | Mengirim read receipt (`messageIds[]`) |
| `session:next` | Menutup ruang aktif dan langsung mencari lawan baru |
| `session:end` | Mengakhiri sesi dan kembali ke lobby |
| `session:report` | Melaporkan pelanggaran (metadata alasan & kode negara, opsi `skipAfterReport`) |

### Server → Client
| Event | Deskripsi |
| --- | --- |
| `stats:update` | Pembaruan jumlah `onlineCount` & `waitingCount` per mode |
| `queue:waiting` | Konfirmasi pengguna sedang menunggu pasangan di antrean |
| `queue:cancelled` | Konfirmasi batal antrean |
| `queue:error` | Pesan validasi / error antrean atau media |
| `match:found` | Pasangan ditemukan (`roomId`, `matchedAt`, `partner`) |
| `message:receive` | Pesan masuk dari lawan bicara |
| `message:ack` | Konfirmasi pesan telah diterima server & diteruskan (`delivered`) |
| `message:read_receipt` | Konfirmasi pesan sudah dibaca lawan (centang biru) |
| `partner:activity` | Status `idle` / `typing` / `recording` dari lawan |
| `partner:disconnected` | Notifikasi lawan keluar (`left`, `skipped`, `offline`, `reported`) |
| `session:ended` | Konfirmasi sesi berakhir & memori dibersihkan |
| `report:submitted` | Konfirmasi laporan telah dicatat ke log moderasi |
| `rate_limit:warning` | Peringatan jika pengiriman pesan terlalu cepat |

Untuk panduan deployment production lengkap (Render, Railway, Vercel & scaling Redis), lihat [`DEPLOY.md`](./DEPLOY.md).
