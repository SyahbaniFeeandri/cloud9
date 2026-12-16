# LAPORAN PENGEMBANGAN APLIKASI CLOUD9 BERBASIS CLOUD

## Squad A — Application Development

<br>

| Item | Keterangan |
|---|---|
| Judul Proyek | Cloud9: Cloud-Based Financial Management and Monitoring Platform |
| Nama Produk | Cloud9 |
| Squad | Squad A — Application Development |
| Mata Kuliah | [Nama Mata Kuliah] |
| Dosen Pengampu | [Nama Dosen] |
| Program Studi | [Nama Program Studi] |
| Fakultas/Universitas | [Nama Fakultas/Universitas] |
| Tahun Akademik | [Tahun Akademik] |
| Repositori | `cloud9-fincloudApp` |

<br>

> **Catatan editorial:** Teks bertanda `[...]` dan gambar bertanda *[lampirkan tangkapan layar]* perlu disesuaikan/dilengkapi sebelum laporan dikumpulkan. Angka pengujian mengacu pada dokumentasi proyek di folder `docs/` dan `tests/`.

---

## LEMBAR IDENTITAS DAN PEMBAGIAN PERAN

| No | Nama Anggota | Kode | Peran | Fokus Bab |
|:--:|---|---|---|---|
| 1 | Farely | Mahasiswa 1 | Frontend Lead | Bab III |
| 2 | Muhammad Farrel | Mahasiswa 2 | Backend/API Developer | Bab IV |
| 3 | Muhammad Feeandri | Mahasiswa 3 | Database Engineer | Bab V |

**Pembagian tanggung jawab utama:**

- **Farely — Frontend Lead:** merancang dan mengimplementasikan antarmuka pengguna berbasis Single Page Application (SPA), mengatur navigasi dan routing, membangun komponen visual, serta memastikan pengalaman pengguna yang konsisten di halaman autentikasi, dashboard, transaksi, dan laporan.
- **Muhammad Farrel — Backend/API Developer:** merancang dan mengimplementasikan REST API, menangani autentikasi dan otorisasi berbasis peran, validasi data, logika bisnis transaksi, integrasi object storage, serta penanganan error dan audit.
- **Muhammad Feeandri — Database Engineer:** merancang model data dan ERD, menulis DDL dan seed data, menetapkan constraint serta index, menjaga integritas data, dan menyediakan query yang mendukung kebutuhan dashboard, laporan, dan audit.

---

## RINGKASAN EKSEKUTIF

Cloud9 adalah platform manajemen dan pemantauan keuangan berbasis cloud yang dikembangkan oleh tim Cloud9. Aplikasi ini membantu pengguna mencatat pemasukan dan pengeluaran, menyimpan bukti transaksi berupa struk atau faktur, memantau arus kas melalui dashboard, serta menghasilkan laporan keuangan yang dapat diekspor dan dicetak.

Squad A bertanggung jawab pada lapisan pengembangan aplikasi (*application development*), yang terdiri atas tiga peran: Frontend Lead, Backend/API Developer, dan Database Engineer. Laporan ini menjelaskan pekerjaan ketiga peran tersebut dalam satu dokumen yang utuh, mulai dari perancangan, implementasi, integrasi, hingga pengujian.

Hasil utama Squad A adalah aplikasi Cloud9 yang berjalan end-to-end: pengguna dapat mendaftar dan masuk, mencatat transaksi, mengunggah struk ke object storage, melihat ringkasan dashboard, dan membuka laporan keuangan. Ketiga lapisan—frontend, API, dan basis data—terhubung melalui kontrak data yang konsisten dan telah diuji melalui unit test serta end-to-end test.

---

## DAFTAR ISI

- Lembar Identitas dan Pembagian Peran
- Ringkasan Eksekutif
- **BAB I — Pendahuluan**
  - 1.1 Latar Belakang
  - 1.2 Tujuan
  - 1.3 Ruang Lingkup Squad A
  - 1.4 Pembagian Peran dan Tanggung Jawab
  - 1.5 Metodologi Pengembangan
  - 1.6 Sistematika Penulisan
- **BAB II — Gambaran Umum Aplikasi**
  - 2.1 Deskripsi Produk
  - 2.2 Arsitektur Aplikasi
  - 2.3 Alur Data End-to-End
  - 2.4 Teknologi yang Digunakan
  - 2.5 Batasan Sistem
- **BAB III — Modul Frontend**
- **BAB IV — Modul Backend/API**
- **BAB V — Modul Basis Data**
- **BAB VI — Integrasi dan Pengujian**
- **BAB VII — Penutup**
- Daftar Pustaka
- Lampiran A–E
- Lembar Pengesahan

---

## BAB I PENDAHULUAN

### 1.1 Latar Belakang

Pengelolaan keuangan pribadi dan tim sering kali dilakukan secara manual menggunakan buku catatan atau spreadsheet. Cara tersebut mudah dimulai, tetapi memiliki keterbatasan: data mudah tercecer, bukti transaksi tidak terpusat, riwayat sulit dicari, dan laporan arus kas membutuhkan waktu lama untuk disusun. Ketika jumlah transaksi bertambah, kebutuhan akan sistem yang terstruktur, aman, dan dapat diakses dari mana saja menjadi semakin tinggi.

Perkembangan teknologi cloud memungkinkan aplikasi keuangan dibangun sebagai layanan terpusat yang ringan dan mudah diakses. Cloud9 dirancang sebagai platform manajemen dan pemantauan keuangan berbasis cloud yang menyatukan pencatatan transaksi, penyimpanan bukti pembayaran, visualisasi dashboard, dan pelaporan dalam satu aplikasi web.

Squad A berfokus pada pengembangan aplikasi, yaitu antarmuka pengguna, layanan API, dan basis data relasional. Ketiga bagian tersebut saling bergantung: frontend membutuhkan API untuk memperoleh dan mengirim data, API membutuhkan basis data untuk menyimpan data secara konsisten, dan basis data membutuhkan model yang tepat agar kebutuhan aplikasi dapat dipenuhi tanpa duplikasi atau kehilangan integritas.

### 1.2 Tujuan

Tujuan penyusunan laporan dan pengembangan aplikasi ini adalah:

1. Membangun aplikasi Cloud9 yang dapat digunakan secara end-to-end untuk mencatat dan memantau keuangan.
2. Menerapkan arsitektur aplikasi berlapis yang memisahkan antarmuka, logika bisnis, dan penyimpanan data.
3. Menyediakan REST API yang aman, konsisten, dan mudah digunakan oleh frontend.
4. Merancang basis data relasional yang mendukung kebutuhan transaksi, dashboard, laporan, dan audit.
5. Menerapkan praktik kerja kolaboratif melalui Git, branch pengembangan, dan pengujian.
6. Mendokumentasikan hasil pekerjaan setiap peran dalam satu laporan yang terpadu.

### 1.3 Ruang Lingkup Squad A

**Termasuk dalam ruang lingkup:**

- Autentikasi dan registrasi pengguna.
- Dashboard ringkasan keuangan.
- Pengelolaan transaksi (tambah, lihat, ubah, hapus).
- Pencarian, filter, dan paginasi transaksi.
- Unggah dan penampilan bukti transaksi (struk/faktur).
- Laporan keuangan bulanan dan per kategori.
- Ekspor CSV dan cetak laporan.
- REST API, validasi, otorisasi, dan audit aktivitas.
- Perancangan dan implementasi basis data MariaDB.

**Di luar ruang lingkup Squad A:**

- Penyediaan infrastruktur server dan orkestrasi container (squad infrastruktur).
- Konfigurasi reverse proxy, TLS, dan hardening jaringan (squad infrastruktur).
- Monitoring dan logging terpusat (squad monitoring).
- Backup otomatis dan disaster recovery (squad reliability).
- Pengujian QA formal lintas squad (squad QA).

Komponen di luar ruang lingkup tersebut tetap disebut sebagai konteks agar pembaca memahami lingkungan tempat aplikasi berjalan, tetapi tidak dibahas sebagai bab tersendiri.

### 1.4 Pembagian Peran dan Tanggung Jawab

| Peran | Anggota | Tanggung Jawab Utama | Keluaran |
|---|---|---|---|
| Frontend Lead | Farely | Merancang UI/UX, membangun SPA, routing, komponen, integrasi API, dan validasi sisi klien | `frontend/index.html`, `frontend/css/`, `frontend/js/`, unit test frontend |
| Backend/API Developer | Muhammad Farrel | Merancang endpoint REST, autentikasi JWT, RBAC, validasi, logika transaksi, integrasi storage, audit | `backend/src/`, unit test backend, spesifikasi API |
| Database Engineer | Muhammad Feeandri | Merancang ERD, DDL, seed, constraint, index, integritas data, dan query pendukung | `database/schema.sql`, `database/seed.sql`, `docs/05-erd-draft.md` |

### 1.5 Metodologi Pengembangan

Pengembangan dilakukan secara iteratif dan inkremental dalam siklus delapan minggu. Setiap iterasi mencakup analisis kebutuhan, perancangan, implementasi, pengujian, dan integrasi. Pekerjaan dibagi berdasarkan peran, tetapi tetap melalui proses integrasi bersama.

Alur kerja Git yang digunakan:

- `main` — kode stabil yang siap didemonstrasikan.
- `develop` — pusat integrasi fitur yang telah diuji.
- Branch personal — `FeeandriDev`, `BojongDev`, `BejekDev`, dan branch pengembang lain sesuai pembagian tim.
- Branch fitur opsional — `feature/<nama-fitur>`.

Sebelum menggabungkan pekerjaan, setiap anggota melakukan `git pull` dari `develop`, menguji perubahan secara mandiri, lalu mengajukan pull request. Konflik diselesaikan secara kolaboratif dengan mempertahankan perilaku yang telah disepakati.

### 1.6 Sistematika Penulisan

- **Bab I** menjelaskan latar belakang, tujuan, ruang lingkup, peran, dan metodologi.
- **Bab II** memberikan gambaran umum produk, arsitektur, alur data, teknologi, dan batasan sistem.
- **Bab III** membahas modul frontend dari sudut pandang Frontend Lead.
- **Bab IV** membahas modul backend/API dari sudut pandang Backend/API Developer.
- **Bab V** membahas modul basis data dari sudut pandang Database Engineer.
- **Bab VI** menjelaskan integrasi ketiga modul serta strategi dan hasil pengujian.
- **Bab VII** memuat kesimpulan, saran, dan refleksi tim.
- **Lampiran** memuat DDL, daftar endpoint, bukti kontribusi, panduan menjalankan aplikasi, dan glosarium.

---

## BAB II GAMBARAN UMUM APLIKASI

### 2.1 Deskripsi Produk

Cloud9 adalah aplikasi web untuk mengelola keuangan pribadi dan tim. Fitur utamanya adalah:

1. **Autentikasi pengguna** dengan registrasi, login, logout, dan profil.
2. **Dashboard finansial** yang menampilkan saldo bersih, pemasukan, pengeluaran, rasio tabungan, tren arus kas, distribusi kategori, dan transaksi terbaru.
3. **Manajemen transaksi** dengan operasi CRUD, pencarian, filter tipe/kategori/periode, dan paginasi.
4. **Penyimpanan bukti transaksi** berupa gambar atau PDF pada object storage yang aksesnya dibatasi.
5. **Laporan keuangan** berupa ringkasan eksekutif, peringkat pengeluaran per kategori, tabel rekapitulasi, ekspor CSV, dan cetak/PDF.
6. **Personalisasi tema** gelap dan terang.

Aplikasi ditujukan untuk pengguna individu yang ingin mencatat keuangan secara rapi, serta administrator yang membutuhkan visibilitas terhadap data pengguna dan audit aktivitas.

### 2.2 Arsitektur Aplikasi

Cloud9 menggunakan arsitektur tiga lapis (*three-tier architecture*) yang dipisahkan berdasarkan tanggung jawab:

```mermaid
flowchart LR
    U[Pengguna] -->|HTTP/HTTPS| FE[Frontend SPA<br/>HTML5 + CSS + ES6]
    FE -->|REST API + JWT| BE[Backend API<br/>Node.js + Express]
    BE -->|Query SQL| DB[(MariaDB<br/>fincloud_db)]
    BE -->|S3 API| MO[(MinIO<br/>Object Storage)]
    BE -->|Presigned URL| FE
```

Penjelasan lapisan:

- **Lapisan presentasi (frontend):** aplikasi SPA yang berjalan di browser, menangani tampilan, navigasi, validasi awal, dan pemanggilan API.
- **Lapisan aplikasi (backend):** REST API yang menangani autentikasi, otorisasi, validasi, logika bisnis, agregasi data, dan integrasi object storage.
- **Lapisan data (database dan storage):** MariaDB menyimpan data relasional, sedangkan MinIO menyimpan berkas struk. Keduanya diakses hanya oleh backend; frontend tidak terhubung langsung ke basis data.

Pemisahan ini memberikan beberapa keuntungan: frontend dapat diubah tanpa mengubah skema data, logika bisnis terpusat di API, dan akses data dapat dikontrol melalui satu pintu.

### 2.3 Alur Data End-to-End

Alur utama aplikasi dapat dijelaskan sebagai berikut:

1. **Registrasi/login.** Pengguna mengirim kredensial ke API. API memverifikasi password dengan bcrypt, menerbitkan JWT, dan mencatat aktivitas ke `audit_logs`.
2. **Penyimpanan sesi.** Frontend menyimpan JWT di `localStorage` dan mengirimkannya pada header `Authorization: Bearer <token>` untuk setiap permintaan.
3. **Pencatatan transaksi.** Pengguna mengisi formulir transaksi. Frontend mengirim data ke API; API memvalidasi tipe, nominal, kategori, dan tanggal, lalu menyimpan baris baru di tabel `transactions`.
4. **Unggah struk.** Setelah transaksi tersimpan, pengguna mengunggah berkas. API mengirim berkas ke MinIO, lalu menyimpan metadata berkas di tabel `receipts`.
5. **Dashboard.** Frontend meminta `/api/dashboard`. API menjalankan query agregasi pada `transactions` dan `categories`, lalu mengembalikan saldo, total pemasukan/pengeluaran, kategori teratas, dan transaksi terbaru.
6. **Laporan.** Frontend meminta `/api/reports/monthly` atau `/api/reports/category`. API mengembalikan agregasi sesuai periode dan tipe yang diminta.
7. **Audit.** Setiap operasi penting (login, gagal login, logout, perubahan profil, CRUD transaksi, unggah struk) dicatat ke `audit_logs`.

### 2.4 Teknologi yang Digunakan

| Lapisan | Teknologi | Fungsi |
|---|---|---|
| Frontend | HTML5, CSS3 (vanilla), JavaScript ES6 | Membangun SPA tanpa framework berat |
| Frontend | Canvas API | Menggambar grafik batang dan donat |
| Frontend | Fetch API, LocalStorage | Komunikasi HTTP dan penyimpanan sesi |
| Backend | Node.js, Express 4 | Menjalankan REST API |
| Backend | `jsonwebtoken`, `bcryptjs` | Autentikasi dan hash password |
| Backend | `mysql2` | Koneksi dan query ke MariaDB |
| Backend | `multer` | Menerima unggahan berkas multipart |
| Backend | AWS SDK for JavaScript v3 | Klien S3 untuk MinIO |
| Backend | `prom-client` | Metrik Prometheus (konteks operasional) |
| Database | MariaDB 11, InnoDB | Penyimpanan relasional transaksional |
| Storage | MinIO (S3-compatible) | Penyimpanan objek struk |
| Pengujian | Node.js built-in test runner | Unit test backend dan frontend |
| Pengujian | Node.js E2E script | Pengujian alur end-to-end |
| Kolaborasi | Git, GitHub, pull request | Manajemen versi dan integrasi |

### 2.5 Batasan Sistem

- Aplikasi berfokus pada pencatatan keuangan; integrasi langsung dengan bank dan transaksi finansial riil tidak termasuk.
- Aplikasi berupa aplikasi web; aplikasi mobile native tidak termasuk.
- Data demo disediakan melalui seed; data pengguna sebenarnya tidak digunakan.
- Konfigurasi produksi (TLS, reverse proxy, monitoring, backup) merupakan tanggung jawab squad lain dan hanya menjadi konteks lingkungan.
- Mekanisme pembayaran, langganan, dan integrasi pihak ketiga di luar object storage tidak termasuk.

---

## BAB III MODUL FRONTEND

> **Penulis bab:** Farely — Frontend Lead

### 3.1 Peran dan Tanggung Jawab

Sebagai Frontend Lead, tugas utama adalah menerjemahkan kebutuhan pengguna menjadi antarmuka yang jelas, konsisten, dan responsif. Lingkup pekerjaan meliputi:

- Merancang struktur halaman dan alur navigasi.
- Membangun SPA dengan routing berbasis hash.
- Membuat komponen visual yang dapat digunakan ulang.
- Menghubungkan antarmuka dengan REST API.
- Menangani status pemuatan, kesalahan, dan umpan balik pengguna.
- Menjaga konsistensi tema, tipografi, dan tata letak.
- Menulis unit test untuk logika finansial dan store.

### 3.2 Analisis Kebutuhan Antarmuka

Kebutuhan antarmuka diturunkan dari use case utama:

| Kebutuhan | Wujud Antarmuka |
|---|---|
| Pengguna dapat masuk dan mendaftar | Halaman login/register dengan validasi form |
| Pengguna dapat melihat ringkasan keuangan | Dashboard dengan kartu KPI dan grafik |
| Pengguna dapat mengelola transaksi | Tabel transaksi, modal tambah/ubah, konfirmasi hapus |
| Pengguna dapat mencari dan memfilter | Toolbar pencarian, filter tipe, kategori, dan periode |
| Pengguna dapat mengunggah struk | Area drag-and-drop, pratinjau, dan penampil struk |
| Pengguna dapat melihat laporan | Halaman laporan dengan ringkasan, peringkat kategori, dan tabel |
| Pengguna dapat mengekspor laporan | Tombol ekspor CSV dan cetak/PDF |
| Pengguna dapat mengubah tema | Tombol dark/light mode |

Prinsip desain yang digunakan:

- **Sederhana:** navigasi utama dapat dipahami tanpa pelatihan.
- **Konsisten:** warna, jarak, tombol, dan tipografi mengikuti design token.
- **Responsif:** tata letak menyesuaikan layar desktop, tablet, dan ponsel.
- **Memberi umpan balik:** setiap aksi memiliki indikator loading, toast, atau modal konfirmasi.

### 3.3 Arsitektur SPA dan Routing

Frontend berupa Single Page Application yang dimuat dari satu `index.html`. Navigasi antarhalaman dilakukan di sisi klien tanpa memuat ulang dokumen. Routing menggunakan hash sehingga tidak memerlukan konfigurasi server tambahan.

Rute utama:

| Rute | Halaman |
|---|---|
| `#/login` | Login |
| `#/register` | Registrasi |
| `#/dashboard` | Dashboard |
| `#/transactions` | Transaksi |
| `#/reports` | Laporan |
| `#/profile` | Profil dan pengaturan |

Mekanisme utama:

- **Auth guard:** rute yang membutuhkan login akan mengarahkan pengguna ke `#/login` jika token tidak ada atau kedaluwarsa.
- **Penyimpanan sesi:** JWT disimpan di `localStorage`; masa berlaku token diperiksa dari klaim `exp`.
- **Pemuatan data:** setiap halaman memanggil API melalui modul `api.js` dan menyimpan hasil sementara di `store.js`.
- **Pemisahan tanggung jawab:** `router.js` mengatur navigasi, `auth.js` menangani autentikasi, `dashboard.js` menangani grafik, `transactions.js` menangani CRUD, dan `reports.js` menangani laporan.

### 3.4 Implementasi Halaman

#### 3.4.1 Halaman Autentikasi

- Desain *split-screen*: sisi kiri menampilkan ringkasan visual platform, sisi kanan berisi formulir.
- Tab dinamis antara login dan registrasi.
- Validasi nama, format email, kekuatan password, dan konfirmasi password.
- Tombol *quick login* untuk akun demo USER dan ADMIN.
- Pesan kesalahan ditampilkan dekat field terkait agar mudah dipahami.

#### 3.4.2 Dashboard

Dashboard menampilkan:

- **Kartu KPI:** saldo bersih, total pemasukan, total pengeluaran, dan rasio tabungan.
- **Grafik batang:** perbandingan pemasukan dan pengeluaran per bulan.
- **Grafik donat:** distribusi pengeluaran per kategori.
- **Transaksi terbaru:** daftar transaksi terakhir beserta kategori dan indikator struk.
- **Widget kesehatan layanan:** status koneksi database dan object storage dari endpoint health.

Grafik digambar dengan Canvas API. Ukuran kanvas disesuaikan dengan *device pixel ratio* agar tajam pada layar beresolusi tinggi.

#### 3.4.3 Halaman Transaksi

Fitur yang tersedia:

- Tabel transaksi dengan kolom tanggal, deskripsi, kategori, tipe, nominal, dan aksi.
- Pencarian teks pada deskripsi dan kategori.
- Filter tipe (semua, pemasukan, pengeluaran), kategori, dan periode.
- Paginasi data.
- Modal tambah dan ubah transaksi.
- Modal konfirmasi hapus.
- Area unggah struk dengan pratinjau.
- Penampil struk dengan opsi unduh.

#### 3.4.4 Halaman Laporan

Halaman laporan menyediakan:

- Ringkasan eksekutif: total pemasukan, total pengeluaran, surplus, rasio tabungan, dan rata-rata pengeluaran harian.
- Pilihan periode: bulan ini, kuartal, tahun berjalan, dan semua waktu.
- Peringkat pengeluaran per kategori dengan progress bar.
- Tabel rekapitulasi frekuensi, nominal, dan persentase.
- Ekspor CSV.
- Cetak atau simpan PDF melalui stylesheet `@media print`.

#### 3.4.5 Profil dan Tema

- Menampilkan nama, email, dan peran pengguna.
- Memungkinkan pembaruan nama dan email.
- Menyediakan tombol pergantian tema gelap/terang.
- Preferensi tema disimpan agar tetap berlaku pada kunjungan berikutnya.

### 3.5 Struktur Berkas dan Komponen

| Berkas/Direktori | Fungsi |
|---|---|
| `frontend/index.html` | Kerangka SPA, kontainer rute, modal, dan layout |
| `frontend/css/variables.css` | Design token, warna, tipografi, tema |
| `frontend/css/base.css` | Reset, layout, sidebar, header, responsivitas |
| `frontend/css/components.css` | Kartu, tombol, tabel, badge, modal, toast |
| `frontend/css/auth.css` | Halaman login dan registrasi |
| `frontend/css/dashboard.css` | Kartu KPI, grafik, aktivitas terbaru |
| `frontend/css/transactions.css` | Toolbar, tabel, area unggah, penampil struk |
| `frontend/css/reports.css` | Ringkasan laporan, progress bar, tata letak cetak |
| `frontend/js/config.js` | Base URL API dan kunci penyimpanan |
| `frontend/js/api.js` | Klien HTTP, header JWT, timeout, penanganan error |
| `frontend/js/store.js` | State store dan cache data |
| `frontend/js/router.js` | Routing hash dan auth guard |
| `frontend/js/auth.js` | Form login/register dan demo login |
| `frontend/js/dashboard.js` | Render KPI dan grafik canvas |
| `frontend/js/transactions.js` | CRUD, filter, pencarian, unggah struk |
| `frontend/js/reports.js` | Kalkulasi laporan dan ekspor CSV |
| `frontend/js/finance.js` | Fungsi finansial murni (cashflow, rasio, kategori) |
| `frontend/js/app.js` | Inisialisasi aplikasi, modal, dan tema |
| `frontend/tests/` | Unit test `finance.js` dan `store.js` |

### 3.6 Tantangan dan Solusi

| Tantangan | Dampak | Solusi |
|---|---|---|
| Mengelola state tanpa framework | Data antarhalaman mudah tidak sinkron | State store terpusat dan pemuatan ulang data setelah mutasi |
| Grafik canvas buram di layar HiDPI | Visual kurang tajam | Penyesuaian skala berdasarkan `devicePixelRatio` |
| Presigned URL struk kedaluwarsa | Gambar struk gagal dimuat | Permintaan URL baru melalui endpoint `receipt-url` saat kedaluwarsa |
| Unggahan berkas besar | Waktu tunggu dan risiko gagal | Validasi ukuran di klien, indikator progres, dan penanganan error |
| Tampilan pada layar kecil | Navigasi dan tabel tidak nyaman | Sidebar responsif, tabel dapat digulir, dan tombol berukuran sentuh |
| Sesi kedaluwarsa | Pengguna tetap di halaman yang membutuhkan login | Pemeriksaan klaim `exp` dan pengalihan ke halaman login |

### 3.7 Hasil dan Bukti

- Seluruh halaman utama telah diimplementasikan: autentikasi, dashboard, transaksi, laporan, dan profil.
- Unit test frontend mencakup perhitungan finansial dan store (14 tes).
- Bukti visual: *[lampirkan tangkapan layar halaman login, dashboard, transaksi, laporan, dan tampilan mobile]*.
- Bukti kode: `frontend/index.html`, `frontend/css/`, `frontend/js/`, `frontend/tests/`.

---

## BAB IV MODUL BACKEND/API

> **Penulis bab:** Muhammad Farrel — Backend/API Developer

### 4.1 Peran dan Tanggung Jawab

Sebagai Backend/API Developer, tanggung jawab utama adalah menyediakan layanan API yang menjadi penghubung antara frontend dan sumber data. Lingkup pekerjaan meliputi:

- Merancang kontrak REST API.
- Mengimplementasikan autentikasi JWT dan otorisasi berbasis peran.
- Memvalidasi input dan menormalisasi data.
- Menulis logika bisnis transaksi dan agregasi laporan.
- Mengintegrasikan object storage untuk berkas struk.
- Menangani error secara konsisten.
- Mencatat audit aktivitas penting.
- Menyediakan pengujian unit untuk fungsi-fungsi inti.

### 4.2 Arsitektur Backend

Backend dibangun dengan Node.js dan Express. Struktur direktori memisahkan konfigurasi, middleware, route, dan utilitas:

| Direktori/Berkas | Fungsi |
|---|---|
| `backend/src/server.js` | Inisialisasi Express, middleware global, pemasangan route, health check |
| `backend/src/config/db.js` | Connection pool MariaDB dan uji koneksi |
| `backend/src/config/storage.js` | Klien S3, bucket, unggah, hapus, dan presigned URL |
| `backend/src/config/metrics.js` | Metrik Prometheus |
| `backend/src/middleware/auth.js` | Verifikasi JWT dan otorisasi |
| `backend/src/middleware/cors.js` | Kebijakan CORS berbasis allowlist |
| `backend/src/routes/auth.js` | Registrasi, login, logout, profil |
| `backend/src/routes/transactions.js` | CRUD transaksi dan struk |
| `backend/src/routes/dashboard.js` | Agregasi dashboard |
| `backend/src/routes/reports.js` | Laporan bulanan dan kategori |
| `backend/src/routes/admin.js` | Data pengguna, audit, dan status sistem |
| `backend/src/utils/audit.js` | Pencatatan audit |
| `backend/src/utils/transactionValidation.js` | Validasi dan normalisasi transaksi |

Siklus permintaan:

1. Permintaan masuk melewati middleware CORS dan parser JSON.
2. Request logger mencatat metode, URL, status, dan durasi.
3. Middleware autentikasi memverifikasi JWT untuk route yang dilindungi.
4. Route menjalankan validasi, query, dan logika bisnis.
5. Respons dikirim dalam format JSON yang konsisten.
6. Error yang tidak tertangani ditangkap middleware error dan dikembalikan sebagai respons 500 tanpa membocorkan detail internal pada mode produksi.

### 4.3 Desain REST API

API menggunakan prinsip REST dengan pembagian resource yang jelas. Ringkasan kelompok endpoint:

| Kelompok | Prefix | Fungsi |
|---|---|---|
| Autentikasi | `/api/auth` | Registrasi, login, logout, profil |
| Transaksi | `/api/transactions` | CRUD transaksi, kategori, struk |
| Dashboard | `/api/dashboard` | Agregasi KPI dan transaksi terbaru |
| Laporan | `/api/reports` | Rekap bulanan dan kategori |
| Admin | `/api/admin` | Pengguna, audit, status sistem |
| Health | `/api/health` | Status API, database, storage |
| Metrics | `/metrics` | Metrik Prometheus (internal) |

Daftar endpoint lengkap terdapat pada **Lampiran B**.

Prinsip kontrak API:

- Respons selalu memiliki properti `success`.
- Data utama dikirim dalam properti yang sesuai (`user`, `transactions`, `data`, dan sebagainya).
- Kode status HTTP mencerminkan hasil: `200` untuk sukses, `201` untuk pembuatan, `400` untuk input tidak valid, `401` untuk autentikasi gagal, `403` untuk akses ditolak, `404` untuk data tidak ditemukan, dan `500` untuk kesalahan server.
- Endpoint yang membutuhkan login menggunakan header `Authorization: Bearer <JWT>`.

### 4.4 Autentikasi dan Otorisasi

**Registrasi dan login:**

- Password di-hash dengan bcrypt (salt rounds 10) sebelum disimpan.
- Login membandingkan password menggunakan `bcrypt.compare`.
- Jika kredensial valid, API menerbitkan JWT yang memuat `id`, `email`, `name`, dan `role`.
- Masa berlaku token default 7 hari dan dapat dikonfigurasi melalui `JWT_EXPIRES_IN`.
- Login gagal dicatat ke audit log, termasuk percobaan dengan email yang tidak terdaftar.

**Otorisasi:**

- Middleware `authenticateToken` memverifikasi tanda tangan dan masa berlaku token.
- Route yang dilindungi menempelkan data pengguna ke `req.user`.
- Setiap query transaksi menyertakan `user_id = ?` sehingga pengguna hanya dapat mengakses datanya sendiri.
- Route admin memeriksa peran `ADMIN`.
- Perubahan peran tidak dilakukan melalui endpoint profil pengguna; pengaturan peran berada di area admin.

**Catatan pengembangan lanjutan:** pemilihan peran saat registrasi sebaiknya dibatasi di sisi server agar pengguna publik selalu memperoleh peran `USER`. Parameter peran sebaiknya hanya dapat digunakan oleh administrator.

### 4.5 Validasi dan Logika Bisnis

Validasi transaksi dipisahkan ke fungsi murni agar mudah diuji:

| Aturan | Perilaku |
|---|---|
| Tipe transaksi | Harus `income` atau `expense` |
| Nominal | Harus berupa angka dan lebih besar dari 0 |
| Kategori | Wajib diisi; dapat berupa nama atau `category_id` |
| Tanggal | Harus format `YYYY-MM-DD` dan merupakan tanggal kalender yang valid |
| Paginasi | `limit` dibatasi 1–1000; `offset` minimal 0 |
| Unggahan struk | MIME type JPG, PNG, WEBP, atau PDF; ukuran maksimal 10 MB |

Validasi dilakukan di backend meskipun frontend juga melakukan validasi awal. Tujuannya adalah memastikan aturan tetap berlaku ketika API dipanggil langsung tanpa melalui antarmuka.

Logika bisnis utama:

- Kategori dicari berdasarkan nama dan tipe untuk mencegah penggunaan kategori yang tidak sesuai.
- Transaksi baru menyimpan `user_id` dari token, bukan dari body, sehingga pengguna tidak dapat memalsukan kepemilikan data.
- Perubahan transaksi memeriksa kepemilikan sebelum memperbarui.
- Penghapusan transaksi juga menghapus metadata struk melalui aturan cascade, sedangkan objek di storage dihapus melalui layanan storage.

### 4.6 Integrasi Object Storage

Struk disimpan di MinIO, bukan di filesystem backend. Mekanisme yang digunakan:

1. Backend memastikan bucket tersedia saat start.
2. Berkas diterima melalui `multer` dengan penyimpanan di memori dan batas ukuran 10 MB.
3. Nama objek dibentuk dari `receipts/{userId}/{transactionId}-{timestamp}-{namaAman}` untuk menghindari tabrakan dan path traversal.
4. Berkas diunggah ke bucket privat.
5. Metadata berkas disimpan di tabel `receipts`.
6. Frontend memperoleh akses melalui presigned URL berumur terbatas (default 3600 detik).
7. Saat struk diganti, berkas baru diunggah terlebih dahulu, baris database ditukar dalam transaksi, lalu berkas lama dihapus setelah commit berhasil.

Pendekatan ini memastikan bucket tidak perlu diekspos publik dan berkas lama tidak hilang jika proses gagal di tengah jalan.

### 4.7 Penanganan Error, Logging, dan Audit

- **Error konsisten:** respons error selalu memiliki `success: false` dan `message`.
- **Error middleware:** kesalahan tak terduga dikembalikan sebagai `500`; detail hanya ditampilkan pada mode pengembangan.
- **Request logger:** setiap permintaan dicatat dengan metode, URL, status, dan durasi.
- **Audit trail:** aktivitas penting dicatat ke tabel `audit_logs` dan stdout terstruktur.
- **Metrik:** jumlah permintaan, latensi, transaksi, unggahan, dan percobaan login diekspos untuk Prometheus.

Aksi yang diaudit antara lain:

- `USER_REGISTER`
- `USER_LOGIN`
- `FAILED_LOGIN`
- `USER_LOGOUT`
- `PROFILE_UPDATE`
- `TRANSACTION_CREATE`
- `TRANSACTION_UPDATE`
- `TRANSACTION_DELETE`
- `RECEIPT_UPLOAD`
- `RECEIPT_DELETE`

### 4.8 Tantangan dan Solusi

| Tantangan | Dampak | Solusi |
|---|---|---|
| CORS antara frontend lokal dan API | Permintaan diblokir browser | Allowlist origin dan konfigurasi `CORS_ORIGINS` |
| Presigned URL di balik reverse proxy | Tanda tangan S3 tidak valid jika host/protokol berubah | Membangun URL mengikuti `X-Forwarded-Proto` dan `X-Forwarded-Host` |
| Unggahan multipart | Error ukuran/tipe tidak konsisten | Menangkap error `multer` dan mengubahnya menjadi JSON |
| Kepemilikan data | Pengguna berpotensi mengakses data pengguna lain | Filter `user_id` pada setiap query dan pemeriksaan sebelum mutasi |
| Penggantian struk | Risiko kehilangan berkas lama | Unggah berkas baru, tukar baris database dalam transaksi, hapus berkas lama setelah commit |
| Validasi tanggal | Tanggal tidak valid seperti `2026-02-31` lolos | Normalisasi dan pemeriksaan tanggal kalender |

### 4.9 Hasil dan Bukti

- Seluruh endpoint utama telah diimplementasikan dan terhubung dengan frontend.
- Unit test backend mencakup autentikasi, CORS, storage, prefiks storage, dan validasi transaksi (26 tes).
- Spesifikasi API tersedia di `backend/Cloud9-API-Spec-Ringkasan.pdf` dan `backend/04-api-spec-draft.pdf`.
- Bukti kode: `backend/src/`, `backend/tests/`.
- Bukti uji: jalankan `cd backend && npm test`; *[lampirkan tangkapan layar hasil test]*.

---

## BAB V MODUL BASIS DATA

> **Penulis bab:** Muhammad Feeandri — Database Engineer

### 5.1 Peran dan Tanggung Jawab

Sebagai Database Engineer, tanggung jawab utama adalah memastikan data aplikasi tersimpan secara konsisten, aman, dan efisien. Lingkup pekerjaan meliputi:

- Merancang Entity Relationship Diagram (ERD).
- Menentukan tipe data, constraint, dan relasi antartabel.
- Menulis DDL untuk membuat basis data dan tabel.
- Menyediakan seed data untuk pengembangan dan demo.
- Menentukan index yang mendukung pola query aplikasi.
- Menjaga integritas data melalui foreign key, unique, check, dan enum.
- Menyediakan query agregasi untuk dashboard dan laporan.
- Menjaga aspek keamanan data pada tingkat basis data.
- Menyediakan antarmuka data bagi backend dan mendukung pengujian integrasi.

### 5.2 Perancangan ERD

Basis data Cloud9 terdiri atas enam tabel utama:

| Tabel | Fungsi |
|---|---|
| `roles` | Master peran pengguna (`USER`, `ADMIN`) |
| `users` | Akun pengguna dan hash password |
| `categories` | Master kategori pemasukan dan pengeluaran |
| `transactions` | Catatan transaksi keuangan |
| `receipts` | Metadata berkas struk di object storage |
| `audit_logs` | Riwayat aktivitas pengguna untuk audit |

Relasi antartabel:

```mermaid
erDiagram
    ROLES ||--o{ USERS : memiliki
    USERS ||--o{ TRANSACTIONS : mencatat
    USERS ||--o{ AUDIT_LOGS : menghasilkan
    CATEGORIES ||--o{ TRANSACTIONS : mengklasifikasikan
    TRANSACTIONS ||--o{ RECEIPTS : memiliki

    ROLES {
        int id PK
        varchar name
        text description
    }
    USERS {
        int id PK
        int role_id FK
        varchar name
        varchar email
        varchar password_hash
        timestamp created_at
        timestamp updated_at
    }
    CATEGORIES {
        int id PK
        enum type
        varchar name
        varchar icon
        varchar color
        timestamp created_at
    }
    TRANSACTIONS {
        int id PK
        int user_id FK
        int category_id FK
        enum transaction_type
        decimal amount
        text description
        date transaction_date
        timestamp created_at
        timestamp updated_at
    }
    RECEIPTS {
        int id PK
        int transaction_id FK
        varchar object_url
        varchar object_key
        varchar filename
        varchar file_type
        int file_size
        timestamp uploaded_at
    }
    AUDIT_LOGS {
        int id PK
        int user_id FK
        varchar action
        varchar entity
        int entity_id
        text details
        varchar ip_address
        timestamp created_at
    }
```

Kardinalitas:

- Satu role dapat dimiliki banyak user; satu user memiliki tepat satu role.
- Satu user dapat memiliki banyak transaksi; satu transaksi dimiliki tepat satu user.
- Satu kategori dapat digunakan banyak transaksi; satu transaksi menggunakan tepat satu kategori.
- Satu transaksi dapat memiliki banyak receipt pada model data, tetapi aplikasi membatasi satu receipt aktif per transaksi.
- Satu user dapat menghasilkan banyak audit log; audit log dapat tetap ada meskipun user dihapus.

### 5.3 Normalisasi

Perancangan mengikuti prinsip normalisasi hingga bentuk normal ketiga (3NF):

**First Normal Form (1NF):**

- Setiap kolom menyimpan nilai atomik.
- Tidak ada grup berulang. Bukti struk dipisahkan ke tabel `receipts`, bukan disimpan sebagai beberapa kolom di `transactions`.
- Setiap baris memiliki primary key.

**Second Normal Form (2NF):**

- Seluruh tabel menggunakan primary key tunggal (`id`), sehingga tidak ada ketergantungan parsial terhadap sebagian primary key gabungan.
- Atribut non-kunci bergantung pada seluruh primary key.

**Third Normal Form (3NF):**

- Atribut non-kunci tidak bergantung pada atribut non-kunci lain.
- Nama dan deskripsi role dipisahkan ke tabel `roles`.
- Metadata kategori (nama, ikon, warna) dipisahkan ke tabel `categories`.
- Metadata berkas struk dipisahkan ke tabel `receipts`.
- Data audit dipisahkan ke tabel `audit_logs`.

**Denormalisasi terkendali:**

Tabel `transactions` menyimpan `transaction_type` yang secara fungsional berkaitan dengan `categories.type`. Pada model yang sepenuhnya ternormalisasi, kolom ini dapat diturunkan dari kategori. Namun, kolom tersebut dipertahankan secara sengaja untuk:

- mempercepat filter dan agregasi berdasarkan tipe transaksi;
- menjaga makna historis transaksi jika kategori berubah;
- menyederhanakan query dashboard dan laporan.

Trade-off-nya adalah adanya redundansi yang harus dijaga konsistensinya oleh aplikasi. Pada pengembangan lanjutan, konsistensi ini dapat diperkuat dengan trigger atau pemeriksaan aplikasi.

Hal serupa berlaku untuk `receipts.object_url` yang dapat diturunkan dari `object_key` dan konfigurasi storage. Nilai tersebut disimpan untuk mempermudah penelusuran dan kompatibilitas data lama.

### 5.4 Data Dictionary

#### 5.4.1 Tabel `roles`

| Kolom | Tipe | Atribut | Keterangan |
|---|---|---|---|
| `id` | INT | PK, AUTO_INCREMENT | Identitas role |
| `name` | VARCHAR(20) | NOT NULL, UNIQUE | Nama role (`USER`, `ADMIN`) |
| `description` | TEXT | NULL | Deskripsi role |

#### 5.4.2 Tabel `users`

| Kolom | Tipe | Atribut | Keterangan |
|---|---|---|---|
| `id` | INT | PK, AUTO_INCREMENT | Identitas user |
| `role_id` | INT | NOT NULL, FK → `roles.id`, ON DELETE RESTRICT | Role pengguna |
| `name` | VARCHAR(100) | NOT NULL | Nama lengkap |
| `email` | VARCHAR(150) | NOT NULL, UNIQUE | Email login |
| `password_hash` | VARCHAR(255) | NOT NULL | Hash bcrypt |
| `created_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP | Waktu diperbarui |

#### 5.4.3 Tabel `categories`

| Kolom | Tipe | Atribut | Keterangan |
|---|---|---|---|
| `id` | INT | PK, AUTO_INCREMENT | Identitas kategori |
| `type` | ENUM('income','expense') | NOT NULL | Jenis kategori |
| `name` | VARCHAR(50) | NOT NULL | Nama kategori |
| `icon` | VARCHAR(50) | DEFAULT 'tag' | Nama ikon |
| `color` | VARCHAR(20) | DEFAULT '#64748b' | Warna kategori |
| `created_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Waktu dibuat |

#### 5.4.4 Tabel `transactions`

| Kolom | Tipe | Atribut | Keterangan |
|---|---|---|---|
| `id` | INT | PK, AUTO_INCREMENT | Identitas transaksi |
| `user_id` | INT | NOT NULL, FK → `users.id`, ON DELETE CASCADE | Pemilik transaksi |
| `category_id` | INT | NOT NULL, FK → `categories.id`, ON DELETE RESTRICT | Kategori transaksi |
| `transaction_type` | ENUM('income','expense') | NOT NULL | Tipe transaksi |
| `amount` | DECIMAL(15,2) | NOT NULL, CHECK (amount > 0) | Nominal transaksi |
| `description` | TEXT | NULL | Deskripsi transaksi |
| `transaction_date` | DATE | NOT NULL | Tanggal transaksi |
| `created_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP | Waktu diperbarui |

#### 5.4.5 Tabel `receipts`

| Kolom | Tipe | Atribut | Keterangan |
|---|---|---|---|
| `id` | INT | PK, AUTO_INCREMENT | Identitas receipt |
| `transaction_id` | INT | NOT NULL, FK → `transactions.id`, ON DELETE CASCADE | Transaksi terkait |
| `object_url` | VARCHAR(500) | NOT NULL | URL objek |
| `object_key` | VARCHAR(255) | NOT NULL | Kunci objek di storage |
| `filename` | VARCHAR(255) | NOT NULL | Nama berkas asli |
| `file_type` | VARCHAR(100) | NOT NULL | MIME type |
| `file_size` | INT | DEFAULT 0 | Ukuran berkas (byte) |
| `uploaded_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Waktu unggah |

#### 5.4.6 Tabel `audit_logs`

| Kolom | Tipe | Atribut | Keterangan |
|---|---|---|---|
| `id` | INT | PK, AUTO_INCREMENT | Identitas audit |
| `user_id` | INT | NULL, FK → `users.id`, ON DELETE SET NULL | Pelaku aktivitas |
| `action` | VARCHAR(50) | NOT NULL | Jenis aksi |
| `entity` | VARCHAR(50) | NULL | Entitas terkait |
| `entity_id` | INT | NULL | ID entitas terkait |
| `details` | TEXT | NULL | Detail aktivitas |
| `ip_address` | VARCHAR(45) | NULL | Alamat IP (mendukung IPv6) |
| `created_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Waktu aktivitas |

### 5.5 Implementasi DDL

DDL lengkap tersedia pada **Lampiran A** dan berkas `database/schema.sql`. Poin penting implementasi:

- Basis data dibuat dengan `CHARACTER SET utf8mb4` dan `COLLATE utf8mb4_unicode_ci` agar mendukung karakter Unicode.
- Seluruh tabel menggunakan `ENGINE=InnoDB` untuk mendukung foreign key dan transaksi.
- Primary key menggunakan `INT AUTO_INCREMENT` untuk kesederhanaan dan performa.
- Timestamp `created_at` dan `updated_at` dikelola otomatis oleh basis data.
- Tabel dibuat dengan `IF NOT EXISTS` agar inisialisasi aman dijalankan berulang.
- Seed data menggunakan `ON DUPLICATE KEY UPDATE` agar idempoten.

### 5.6 Integritas Data

**Foreign key dan kebijakan penghapusan:**

| Relasi | Aturan | Alasan |
|---|---|---|
| `users.role_id` → `roles.id` | `ON DELETE RESTRICT` | Role yang masih digunakan tidak boleh dihapus |
| `transactions.user_id` → `users.id` | `ON DELETE CASCADE` | Transaksi tidak bermakna tanpa pemilik; mendukung penghapusan akun pada demo |
| `transactions.category_id` → `categories.id` | `ON DELETE RESTRICT` | Kategori yang sudah dipakai harus dipertahankan agar riwayat tetap valid |
| `receipts.transaction_id` → `transactions.id` | `ON DELETE CASCADE` | Metadata struk mengikuti transaksi |
| `audit_logs.user_id` → `users.id` | `ON DELETE SET NULL` | Audit tetap disimpan meskipun pengguna dihapus |

**Constraint lain:**

- `users.email` UNIQUE untuk mencegah akun ganda.
- `roles.name` UNIQUE untuk mencegah duplikasi role.
- `transactions.amount` CHECK > 0 untuk menolak nominal nol atau negatif.
- `ENUM` pada `categories.type` dan `transactions.transaction_type` untuk membatasi nilai yang valid.
- `NOT NULL` pada kolom wajib untuk mencegah data kosong.

**Pertimbangan:** `ON DELETE CASCADE` pada transaksi memudahkan pengelolaan data demo, tetapi pada sistem produksi perlu dipertimbangkan soft delete atau retensi data untuk memenuhi kebutuhan audit dan pemulihan.

### 5.7 Index dan Performa

Index yang didefinisikan:

| Index | Kolom | Tujuan |
|---|---|---|
| `PRIMARY` | `id` | Pencarian berdasarkan primary key |
| `uq_users_email` (implisit dari UNIQUE) | `email` | Login dan pencegahan duplikasi email |
| `uq_roles_name` (implisit dari UNIQUE) | `name` | Pencarian role |
| `idx_transactions_user_date` | (`user_id`, `transaction_date`) | Filter transaksi per pengguna dan pengurutan berdasarkan tanggal |
| `idx_transactions_category` | (`category_id`) | Join dan filter kategori |
| `idx_audit_logs_user` | (`user_id`) | Audit per pengguna |
| `idx_audit_logs_action` | (`action`) | Filter jenis aksi |
| `idx_audit_logs_created` | (`created_at`) | Urutan kronologis audit |

**Alasan composite index `(user_id, transaction_date)`:**

Query utama transaksi memiliki pola:

```sql
SELECT ...
FROM transactions t
JOIN categories c ON t.category_id = c.id
WHERE t.user_id = ?
ORDER BY t.transaction_date DESC, t.id DESC
LIMIT ? OFFSET ?;
```

Index komposit memungkinkan basis data memfilter `user_id` terlebih dahulu, lalu memanfaatkan `transaction_date` untuk rentang tanggal dan pengurutan. Urutan kolom penting: kolom dengan predikat kesetaraan (`user_id`) ditempatkan sebelum kolom yang digunakan untuk rentang/pengurutan (`transaction_date`).

**Query agregasi dashboard dan laporan:**

```sql
-- Ringkasan dashboard
SELECT
  COALESCE(SUM(CASE WHEN transaction_type = 'income' THEN amount ELSE 0 END), 0) AS total_income,
  COALESCE(SUM(CASE WHEN transaction_type = 'expense' THEN amount ELSE 0 END), 0) AS total_expense,
  COUNT(id) AS total_count
FROM transactions
WHERE user_id = ?;
```

```sql
-- Rekap bulanan
SELECT
  MONTH(transaction_date) AS month,
  SUM(CASE WHEN transaction_type = 'income' THEN amount ELSE 0 END) AS income,
  SUM(CASE WHEN transaction_type = 'expense' THEN amount ELSE 0 END) AS expense,
  COUNT(id) AS count
FROM transactions
WHERE user_id = ? AND YEAR(transaction_date) = ?
GROUP BY MONTH(transaction_date)
ORDER BY month ASC;
```

```sql
-- Rekap per kategori
SELECT c.id, c.name, c.color, c.icon,
       SUM(t.amount) AS total_amount,
       COUNT(t.id) AS transaction_count
FROM transactions t
JOIN categories c ON t.category_id = c.id
WHERE t.user_id = ? AND t.transaction_type = ?
GROUP BY c.id, c.name, c.color, c.icon
ORDER BY total_amount DESC;
```

**Catatan optimasi:** Penggunaan fungsi pada kolom, seperti `YEAR(transaction_date)` dan `MONTH(transaction_date)`, dapat menghalangi pemanfaatan index pada dataset besar. Untuk peningkatan performa, filter dapat ditulis sebagai rentang tanggal:

```sql
WHERE user_id = ?
  AND transaction_date >= '2026-01-01'
  AND transaction_date <  '2027-01-01'
```

Dengan cara ini, index `(user_id, transaction_date)` dapat dimanfaatkan lebih optimal. Verifikasi rencana eksekusi dapat dilakukan dengan:

```sql
EXPLAIN SELECT ...;
```

Hal yang perlu diperiksa pada hasil `EXPLAIN`: jenis akses (`type`), index yang dipilih (`key`), jumlah baris yang diperiksa (`rows`), dan apakah terjadi `filesort` yang tidak perlu.

**Saran index lanjutan:** jika volume data meningkat dan filter tipe sering digunakan, pertimbangkan index komposit `(user_id, transaction_type, transaction_date)`. Namun, index tambahan harus dievaluasi karena memperlambat operasi tulis dan menambah penggunaan penyimpanan.

### 5.8 Seed Data

Seed data disediakan dalam `database/seed.sql` dan mencakup:

| Data | Jumlah | Keterangan |
|---|---:|---|
| Role | 2 | `USER`, `ADMIN` |
| Kategori pemasukan | 5 | Salary, Business, Investment, Bonus, Other |
| Kategori pengeluaran | 9 | Food, Transportation, Housing, Education, Healthcare, Entertainment, Shopping, Utilities, Other |
| Pengguna demo | 2 | `user@cloud9.local`, `admin@cloud9.local` (password `password123`) |
| Transaksi contoh | 6 | Pemasukan gaji dan beberapa pengeluaran |
| Audit log awal | 3 | Registrasi user/admin dan pembuatan transaksi seed |

Seed bersifat idempoten: role dan user menggunakan `ON DUPLICATE KEY UPDATE`, sedangkan kategori dan transaksi diarahkan agar tidak menggandakan data ketika dijalankan ulang pada lingkungan pengembangan.

### 5.9 Integrasi Basis Data dengan API

Backend mengakses MariaDB melalui `mysql2` connection pool. Prinsip yang diterapkan:

1. **Query terparameter:** seluruh nilai dari pengguna dikirim sebagai parameter (`?`), bukan disisipkan ke string SQL. Ini mencegah SQL injection.
2. **Filter kepemilikan:** query transaksi selalu menyertakan `user_id = ?` dari token, bukan dari input pengguna.
3. **Agregasi di basis data:** perhitungan total, rata-rata, dan pengelompokan dilakukan dengan `SUM`, `COUNT`, `GROUP BY`, dan `CASE` agar data tidak perlu diambil seluruhnya ke aplikasi.
4. **Transaksi database:** penggantian receipt menggunakan `beginTransaction`, `commit`, dan `rollback` agar metadata lama dan baru tidak berada dalam kondisi setengah jadi.
5. **Audit:** operasi penting menulis ke `audit_logs` setelah operasi utama berhasil.
6. **Connection pool:** koneksi dikelola pool untuk mengurangi biaya membuka koneksi baru.

Contoh pemetaan endpoint ke tabel:

| Endpoint | Tabel yang Digunakan |
|---|---|
| `POST /api/auth/register` | `users`, `roles`, `audit_logs` |
| `POST /api/auth/login` | `users`, `roles`, `audit_logs` |
| `GET /api/transactions` | `transactions`, `categories`, `receipts` |
| `POST /api/transactions` | `transactions`, `categories`, `audit_logs` |
| `POST /api/transactions/:id/receipt` | `transactions`, `receipts`, `audit_logs` |
| `GET /api/dashboard` | `transactions`, `categories`, `receipts` |
| `GET /api/reports/monthly` | `transactions` |
| `GET /api/reports/category` | `transactions`, `categories` |
| `GET /api/admin/audit-logs` | `audit_logs`, `users` |

### 5.10 Keputusan Desain dan Evaluasi

| Keputusan | Alternatif | Alasan | Dampak |
|---|---|---|---|
| `DECIMAL(15,2)` untuk nominal | `FLOAT`/`DOUBLE` | Presisi uang; menghindari galat pembulatan | Perhitungan akurat hingga 2 desimal |
| `ENUM` untuk tipe | Tabel lookup | Sederhana dan cepat untuk nilai yang stabil | Kurang fleksibel jika tipe baru sering ditambah |
| `INT AUTO_INCREMENT` untuk PK | UUID | Ringkas, cepat, mudah diindeks | Kurang cocok untuk sistem terdistribusi |
| `DATE` untuk tanggal transaksi | `DATETIME` | Transaksi dikelompokkan per hari | Waktu presisi tinggi tidak tersedia |
| `CASCADE` pada transaksi | Soft delete | Menjaga konsistensi data demo | Risiko kehilangan riwayat jika tidak dibatasi |
| `RESTRICT` pada kategori | `CASCADE` | Melindungi integritas riwayat transaksi | Kategori yang terpakai tidak dapat dihapus |
| Index komposit `(user_id, transaction_date)` | Index terpisah | Mendukung filter dan urutan sekaligus | Menambah biaya tulis |
| `utf8mb4` | `latin1` | Mendukung karakter Unicode | Sedikit lebih besar dalam penyimpanan |
| `InnoDB` | `MyISAM` | Mendukung FK dan transaksi | Sedikit lebih kompleks |

### 5.11 Tantangan dan Solusi

| Tantangan | Dampak | Solusi |
|---|---|---|
| Konsistensi nilai `transaction_type` dengan `categories.type` | Data tipe bisa tidak cocok dengan kategori | Validasi backend dan penggunaan kategori berdasarkan tipe |
| Seed dijalankan berulang | Data demo berlipat | `ON DUPLICATE KEY UPDATE` dan pemilihan kunci yang tepat |
| Penghapusan user | Transaksi dan audit ikut terdampak | Kebijakan cascade dan set null yang disengaja |
| Presisi nominal | Pembulatan tidak akurat | `DECIMAL(15,2)` dan konversi angka di aplikasi |
| Filter tanggal | Index tidak optimal jika memakai fungsi | Dukungan filter rentang tanggal dan evaluasi `EXPLAIN` |
| Ukuran data audit | Tabel audit tumbuh cepat | Index untuk pencarian dan rencana retensi/arsip |
| Perbedaan zona waktu | Tanggal transaksi bergeser | Penyimpanan `DATE` dan normalisasi `YYYY-MM-DD` di API |

### 5.12 Hasil dan Bukti

- Skema basis data berhasil dibuat: 6 tabel, foreign key, check constraint, dan 5 index sekunder.
- Seed data berhasil dimuat: 2 role, 14 kategori, 2 user demo, 6 transaksi contoh, dan 3 audit log awal.
- Integritas data terverifikasi melalui pengujian: email duplikat ditolak, nominal tidak valid ditolak, kategori tidak valid ditolak, dan foreign key mencegah penghapusan data yang masih direferensikan.
- Query dashboard, laporan bulanan, dan rekap kategori telah mendukung kebutuhan frontend.
- Bukti kode: `database/schema.sql`, `database/seed.sql`, `docs/05-erd-draft.md`, `docs/diagrams/erd-cloud9.png`.
- Bukti uji: *[lampirkan tangkapan layar struktur tabel, hasil seed, dan hasil query]*.

---

## BAB VI INTEGRASI DAN PENGUJIAN

> **Bab bersama:** disusun oleh ketiga anggota Squad A.

### 6.1 Skenario End-to-End

Skenario utama yang diuji menggambarkan perjalanan pengguna dari login hingga laporan:

```text
Login
  → Dashboard
  → Tambah transaksi
  → Unggah struk
  → Lihat dashboard terbaru
  → Buka laporan
  → Ekspor/cetak laporan
  → Ubah/hapus transaksi
```

Detail langkah:

1. Pengguna membuka aplikasi dan login menggunakan akun demo atau akun hasil registrasi.
2. Frontend menyimpan JWT dan mengarahkan pengguna ke dashboard.
3. Pengguna menambahkan transaksi pemasukan atau pengeluaran.
4. API memvalidasi data, menyimpan transaksi, dan mencatat audit.
5. Pengguna mengunggah struk; API menyimpan berkas ke MinIO dan metadata ke `receipts`.
6. Dashboard memuat ulang data dan menampilkan saldo, total, grafik, serta transaksi terbaru.
7. Pengguna membuka halaman laporan dan memilih periode.
8. Pengguna mengekspor CSV atau mencetak laporan.
9. Pengguna mengubah atau menghapus transaksi; data dan struk terkait diperbarui.

### 6.2 Integrasi Frontend–API

- Modul `api.js` menjadi satu pintu komunikasi HTTP.
- Header `Authorization` ditambahkan otomatis dari token yang tersimpan.
- Timeout dan error jaringan ditangani dan diterjemahkan menjadi pesan yang dapat dipahami pengguna.
- Setiap mutasi data memicu pemuatan ulang data terkait agar tampilan konsisten.
- Presigned URL struk diperbarui ketika tautan lama kedaluwarsa.
- Status loading ditampilkan selama permintaan berlangsung untuk menghindari aksi ganda.

### 6.3 Integrasi API–Basis Data

- Backend menggunakan connection pool untuk efisiensi.
- Query terparameter mencegah SQL injection.
- Join `transactions`–`categories` menghasilkan data kategori yang lengkap untuk tabel dan grafik.
- Left join `transactions`–`receipts` memungkinkan transaksi tanpa struk tetap tampil.
- Query agregasi menghasilkan KPI dan laporan tanpa memindahkan seluruh data ke frontend.
- Pemeriksaan kepemilikan `user_id` diterapkan pada setiap operasi baca dan tulis.

### 6.4 Integrasi API–Object Storage

- Berkas struk tidak disimpan di basis data; hanya metadatanya.
- Bucket bersifat privat; akses diberikan melalui presigned URL berumur terbatas.
- Nama objek menyertakan `userId` dan `transactionId` untuk keterlacakan.
- Penggantian struk menggunakan urutan: unggah baru → tukar metadata dalam transaksi → hapus lama.
- Jika terjadi kegagalan, rollback database dan pembersihan objek baru dilakukan agar tidak ada data yatim.

### 6.5 Strategi dan Skenario Pengujian

Pengujian dilakukan pada tiga tingkat:

| Tingkat | Alat | Cakupan |
|---|---|---|
| Unit test backend | `node --test` | Autentikasi, CORS, storage, prefiks storage, validasi transaksi |
| Unit test frontend | `node --test` | Kalkulasi finansial dan store |
| End-to-end | Script Node.js | Alur login, transaksi, struk, dashboard, laporan, isolasi data, RBAC |

Skenario pengujian utama:

| No | Skenario | Hasil yang Diharapkan | Status |
|:--:|---|---|---|
| 1 | Registrasi akun baru | Akun dibuat, token diterbitkan | Lulus |
| 2 | Login kredensial valid | Token dan data user diterima | Lulus |
| 3 | Login kredensial salah | Respons `401`, audit gagal login | Lulus |
| 4 | Quick login USER dan ADMIN | Masuk sesuai peran | Lulus |
| 5 | Tambah transaksi pemasukan | Data tersimpan dan tampil | Lulus |
| 6 | Tambah transaksi pengeluaran | Data tersimpan dan tampil | Lulus |
| 7 | Ubah transaksi | Perubahan tersimpan | Lulus |
| 8 | Hapus transaksi | Data dan struk terkait terhapus | Lulus |
| 9 | Unggah struk JPG/PNG/PDF | Berkas dan metadata tersimpan | Lulus |
| 10 | Akses struk melalui presigned URL | Berkas dapat dibuka | Lulus |
| 11 | Akses struk tanpa URL valid | Ditolak | Lulus |
| 12 | Dashboard setelah transaksi | KPI dan grafik diperbarui | Lulus |
| 13 | Laporan bulanan | Rekap sesuai periode | Lulus |
| 14 | Laporan per kategori | Peringkat dan total sesuai | Lulus |
| 15 | Ekspor CSV | Berkas CSV terunduh | Lulus |
| 16 | Cetak laporan | Tata letak cetak rapi | Lulus |
| 17 | Isolasi antar-user | User tidak dapat melihat data user lain | Lulus |
| 18 | RBAC admin | Endpoint admin hanya untuk ADMIN | Lulus |
| 19 | Validasi nominal/tanggal | Input tidak valid ditolak | Lulus |
| 20 | Variasi 20 transaksi | Semua variasi berhasil diproses | Lulus |

### 6.6 Hasil Pengujian

| Pengujian | Jumlah | Hasil |
|---|---:|---|
| Unit test backend | 26 tes | Lulus |
| Unit test frontend | 14 tes | Lulus |
| End-to-end check | 78 check | 78/78 lulus |

Ringkasan:

- Alur utama dari login hingga laporan berjalan tanpa error.
- Data antar-pengguna terisolasi.
- Hak akses admin berfungsi.
- Unggah dan pengambilan struk berhasil.
- Data uji dibersihkan otomatis setelah pengujian agar baseline tetap terjaga.
- *[Lampirkan log hasil test dan tangkapan layar.]*

### 6.7 Kendala Integrasi dan Solusi

| Kendala | Penyebab | Solusi |
|---|---|---|
| CORS saat pengembangan lokal | Origin frontend berbeda dengan API | Allowlist origin dan konfigurasi environment |
| Presigned URL gagal di balik proxy | Host/protokol tanda tangan tidak cocok | Membangun URL dari header proxy |
| Struk tidak tampil setelah beberapa waktu | URL presigned kedaluwarsa | Refresh URL melalui endpoint khusus |
| Error unggah tidak informatif | Error `multer` tidak seragam | Normalisasi error menjadi JSON |
| Data ganda saat seed ulang | Seed dijalankan berulang | `ON DUPLICATE KEY UPDATE` |
| Perbedaan format tanggal | Frontend mengirim format berbeda | Normalisasi `YYYY-MM-DD` di backend |
| Tampilan tabel di layar kecil | Lebar kolom berlebih | Gulir horizontal dan layout responsif |

---

## BAB VII PENUTUP

### 7.1 Kesimpulan

**Frontend Lead:**

Antarmuka Cloud9 berhasil dibangun sebagai SPA ringan tanpa framework berat. Halaman autentikasi, dashboard, transaksi, laporan, dan profil telah terhubung dengan API. Penggunaan design token, komponen reusable, dan penanganan status pemuatan membuat pengalaman pengguna konsisten. Unit test pada logika finansial dan store membantu menjaga kebenaran perhitungan di sisi klien.

**Backend/API Developer:**

REST API Cloud9 telah menyediakan layanan yang dibutuhkan frontend, mulai dari autentikasi, CRUD transaksi, dashboard, laporan, hingga admin. Autentikasi JWT, hash password, validasi input, pemeriksaan kepemilikan data, dan audit trail diterapkan untuk menjaga keamanan dan ketertelusuran. Integrasi object storage memungkinkan penyimpanan struk secara aman melalui presigned URL.

**Database Engineer:**

Model data Cloud9 telah dirancang dalam enam tabel yang ternormalisasi dengan relasi dan constraint yang jelas. Penggunaan `DECIMAL` untuk nominal, `ENUM` untuk tipe, foreign key dengan kebijakan cascade/restrict/set null, serta index komposit mendukung kebutuhan aplikasi. Seed data dan query agregasi mempermudah pengembangan, demo, dan pelaporan. Evaluasi desain juga mengidentifikasi titik optimasi, seperti penggunaan rentang tanggal agar index lebih efektif.

### 7.2 Saran Pengembangan

1. **Migrasi basis data:** gunakan alat migrasi (misalnya Flyway atau Knex) agar perubahan skema tercatat dan dapat diulang.
2. **Soft delete:** pertimbangkan penandaan `deleted_at` pada transaksi untuk menjaga riwayat dan mendukung pemulihan.
3. **Konsistensi tipe transaksi:** tambahkan trigger atau validasi terpusat agar `transaction_type` selalu sesuai dengan `categories.type`.
4. **Keamanan registrasi:** batasi pemilihan role saat registrasi publik; role baru sebaiknya selalu `USER`.
5. **Rate limiting:** tambahkan pembatasan percobaan login dan permintaan API untuk mengurangi risiko penyalahgunaan.
6. **Refresh token:** pertimbangkan mekanisme refresh token agar sesi panjang lebih aman.
7. **Index lanjutan:** evaluasi index `(user_id, transaction_type, transaction_date)` jika volume data dan pola filter meningkat.
8. **Audit retention:** tetapkan kebijakan retensi dan arsip untuk `audit_logs`.
9. **Aksesibilitas:** tingkatkan dukungan navigasi keyboard, label ARIA, dan kontras warna.
10. **Observabilitas:** integrasikan metrik aplikasi dan basis data ke dashboard operasional yang dikelola squad monitoring.

### 7.3 Refleksi Tim

Pembagian peran yang jelas memungkinkan setiap anggota mendalami bidangnya, sementara integrasi berkala memastikan pekerjaan tetap selaras. Tantangan terbesar bukan hanya menulis kode, tetapi menyepakati kontrak data: nama field, format tanggal, struktur respons, dan perilaku error. Kesepakatan ini mempermudah frontend, backend, dan basis data bekerja secara paralel.

Melalui proyek ini, tim belajar bahwa kualitas aplikasi tidak hanya ditentukan oleh fitur yang terlihat, tetapi juga oleh konsistensi data, keamanan, pengujian, dan dokumentasi. Kolaborasi melalui Git, pull request, dan pengujian mandiri membantu menjaga stabilitas ketika beberapa orang bekerja pada bagian yang berbeda.

---

## DAFTAR PUSTAKA

1. Cloud9. (2026). *Cloud9: Cloud-Based Financial Management and Monitoring Platform* [Repositori proyek]. `cloud9-fincloudApp`.
2. MariaDB Foundation. (2026). *MariaDB Documentation*. https://mariadb.org/documentation/
3. OpenJS Foundation. (2026). *Express.js Documentation*. https://expressjs.com/
4. Mozilla. (2026). *MDN Web Docs: JavaScript, Fetch API, and Web Storage*. https://developer.mozilla.org/
5. OWASP Foundation. (2026). *SQL Injection Prevention Cheat Sheet*. https://cheatsheetseries.owasp.org/
6. Amazon Web Services. (2026). *Amazon S3 Presigned URLs*. https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-presigned-url.html
7. Oracle. (2026). *MySQL 8.4 Reference Manual: InnoDB Storage Engine*. https://dev.mysql.com/doc/refman/8.4/en/innodb-storage-engine.html
8. Node.js. (2026). *Node.js Test Runner*. https://nodejs.org/api/test.html
9. Sommerville, I. (2016). *Software Engineering* (10th ed.). Pearson.

---

## LAMPIRAN

### Lampiran A — DDL Basis Data

```sql
-- ============================================
-- Cloud9 Database Schema (MariaDB / MySQL compatible)
-- Database: fincloud_db
-- ============================================

CREATE DATABASE IF NOT EXISTS fincloud_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE fincloud_db;

-- 1. Roles Table
CREATE TABLE IF NOT EXISTS roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL UNIQUE,
    description TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Users Table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    role_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_users_role FOREIGN KEY (role_id) REFERENCES roles(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. Categories Table
CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    type ENUM('income', 'expense') NOT NULL,
    name VARCHAR(50) NOT NULL,
    icon VARCHAR(50) DEFAULT 'tag',
    color VARCHAR(20) DEFAULT '#64748b',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 4. Transactions Table
CREATE TABLE IF NOT EXISTS transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    category_id INT NOT NULL,
    transaction_type ENUM('income', 'expense') NOT NULL,
    amount DECIMAL(15,2) NOT NULL CHECK (amount > 0),
    description TEXT,
    transaction_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_transactions_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_transactions_category FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE INDEX idx_transactions_user_date ON transactions(user_id, transaction_date);
CREATE INDEX idx_transactions_category ON transactions(category_id);

-- 5. Receipts (Bukti Transaksi) Table
CREATE TABLE IF NOT EXISTS receipts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    transaction_id INT NOT NULL,
    object_url VARCHAR(500) NOT NULL,
    object_key VARCHAR(255) NOT NULL,
    filename VARCHAR(255) NOT NULL,
    file_type VARCHAR(100) NOT NULL,
    file_size INT DEFAULT 0,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_receipts_transaction FOREIGN KEY (transaction_id) REFERENCES transactions(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 6. Audit Logs Table
CREATE TABLE IF NOT EXISTS audit_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NULL,
    action VARCHAR(50) NOT NULL,
    entity VARCHAR(50),
    entity_id INT,
    details TEXT,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_audit_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE INDEX idx_audit_logs_user ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_action ON audit_logs(action);
CREATE INDEX idx_audit_logs_created ON audit_logs(created_at);
```

### Lampiran B — Daftar Endpoint REST API

| Method | Endpoint | Akses | Fungsi |
|---|---|---|---|
| `POST` | `/api/auth/register` | Publik | Registrasi akun baru |
| `POST` | `/api/auth/login` | Publik | Login dan penerbitan JWT |
| `POST` | `/api/auth/logout` | Login | Catat logout ke audit |
| `GET` | `/api/auth/profile` | Login | Ambil profil pengguna aktif |
| `PUT` | `/api/auth/profile` | Login | Perbarui nama/email |
| `GET` | `/api/transactions/categories` | Login | Daftar kategori |
| `GET` | `/api/transactions` | Login | Daftar transaksi (filter, pencarian, paginasi) |
| `GET` | `/api/transactions/:id` | Login | Detail transaksi milik pengguna |
| `POST` | `/api/transactions` | Login | Buat transaksi baru |
| `PUT` | `/api/transactions/:id` | Login | Ubah transaksi |
| `DELETE` | `/api/transactions/:id` | Login | Hapus transaksi |
| `GET` | `/api/transactions/:id/receipt-url` | Login | Presigned URL struk |
| `POST` | `/api/transactions/:id/receipt` | Login | Unggah struk |
| `DELETE` | `/api/transactions/:id/receipt` | Login | Hapus struk |
| `GET` | `/api/dashboard` | Login | Agregasi KPI dashboard |
| `GET` | `/api/reports/monthly` | Login | Rekap arus kas bulanan |
| `GET` | `/api/reports/category` | Login | Rekap pengeluaran per kategori |
| `GET` | `/api/admin/users` | Admin | Daftar pengguna |
| `GET` | `/api/admin/audit-logs` | Admin | Riwayat audit |
| `GET` | `/api/admin/system-status` | Admin | Status sistem |
| `GET` | `/api/health` | Publik | Status API, database, storage |
| `GET` | `/metrics` | Internal | Metrik Prometheus |

> Route autentikasi juga tersedia sebagai alias tanpa prefix `/auth`: `/api/register`, `/api/login`, `/api/logout`, dan `/api/profile`.

### Lampiran C — Kontribusi dan Bukti

| Peran | Berkas/Direktori Utama | Bukti yang Dapat Dilampirkan |
|---|---|---|
| Frontend Lead | `frontend/index.html`, `frontend/css/`, `frontend/js/`, `frontend/tests/` | Tangkapan layar UI, hasil `npm test` (14 tes), riwayat commit branch |
| Backend/API Developer | `backend/src/`, `backend/tests/` | Spesifikasi API, hasil `npm test` (26 tes), contoh request/response |
| Database Engineer | `database/schema.sql`, `database/seed.sql`, `docs/05-erd-draft.md`, `docs/diagrams/erd-cloud9.png` | DDL, ERD, hasil seed, hasil `EXPLAIN`, uji integritas |
| Bersama | `README.md`, `docs/13-use-case.md`, `docs/22-test-checklist-qa-report.md`, `tests/e2e/` | Log E2E 78/78, tangkapan layar dashboard/report, notulen |

> Lampirkan tangkapan layar riwayat commit dari branch masing-masing sebagai bukti kontribusi individu.

### Lampiran D — Panduan Menjalankan Aplikasi

**Prasyarat:**

- Node.js 18 atau lebih baru.
- MariaDB 11 (lokal atau container).
- MinIO (lokal atau container).
- Docker Compose (opsional, untuk menjalankan seluruh stack).

**Menjalankan backend secara lokal:**

```bash
cd backend
npm install
npm run dev
# API tersedia di http://localhost:5000/api
```

**Menjalankan frontend secara lokal:**

```bash
cd frontend
npm start
# Aplikasi tersedia di http://localhost:3000
```

**Menjalankan seluruh stack dengan Docker Compose:**

```bash
cp .env.example .env
# sesuaikan kredensial pada .env
docker compose up -d --build
# akses aplikasi di https://localhost:8443 atau http://localhost:8080
```

**Menjalankan pengujian:**

```bash
cd backend && npm test
cd ../frontend && npm test
cd .. && node tests/e2e/transactions.e2e.mjs
```

### Lampiran E — Glosarium

| Istilah | Penjelasan |
|---|---|
| API | Antarmuka yang memungkinkan frontend berkomunikasi dengan backend |
| DDL | Data Definition Language, perintah untuk mendefinisikan struktur basis data |
| ERD | Entity Relationship Diagram, diagram relasi antarentitas |
| Foreign Key | Kolom yang merujuk primary key tabel lain untuk menjaga integritas |
| Index | Struktur bantu untuk mempercepat pencarian data |
| JWT | JSON Web Token, token bertanda tangan untuk autentikasi |
| MinIO | Object storage yang kompatibel dengan API S3 |
| Normalisasi | Proses menyusun tabel untuk mengurangi redundansi dan anomali |
| Presigned URL | URL sementara yang ditandatangani untuk mengakses objek privat |
| RBAC | Role-Based Access Control, otorisasi berdasarkan peran |
| SPA | Single Page Application, aplikasi web yang berpindah halaman tanpa reload |
| 3NF | Third Normal Form, tingkat normalisasi yang mengurangi ketergantungan transitif |

---

## LEMBAR PENGESAHAN

Laporan ini disusun oleh Squad A — Application Development sebagai bagian dari pengembangan proyek Cloud9.

| Peran | Nama | Tanda Tangan |
|---|---|---|
| Frontend Lead | Farely | |
| Backend/API Developer | Muhammad Farrel | |
| Database Engineer | Muhammad Feeandri | |

<br>

Mengetahui,

Dosen Pengampu

<br><br><br>

[Nama Dosen]

Tanggal: [Tanggal Pengesahan]
