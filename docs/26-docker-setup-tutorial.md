# Tutorial Setup Docker — Cloud9

> **Proyek**: Cloud9 — Cloud-Based Financial Management & Monitoring Platform
> **Tim**: Cloud9
> **Pemilik proses**: DevOps & Container Engineer
> **Versi**: 1.0
> **Tanggal**: 24 November 2026
> **Status**: Aktif
> **Prasyarat**: Docker Desktop (Windows/macOS) atau Docker Engine + Compose plugin (Linux) sudah terpasang

---

## 1. Tujuan

Dokumen ini memandu langkah demi langkah menjalankan seluruh stack Cloud9
dengan Docker Compose, **mulai dari kondisi Docker baru selesai diinstal
sampai aplikasi terverifikasi berjalan**. Pembaca tidak perlu menyiapkan
MariaDB, MinIO, Nginx, atau Node.js secara manual di host — semuanya berjalan
sebagai container.

Estimasi waktu: **15–30 menit** (unduh image ±3–5 GB pada run pertama).

---

## 2. Stack yang Dijalankan

Seluruh definisi berada di [`docker-compose.yml`](../docker-compose.yml) pada
root repositori (12 service):

| No | Service | Image / Build | Port Host | Peran |
|:--:|---|---|---|---|
| 1 | `mariadb` | `mariadb:11` | `127.0.0.1:3306` | Database relasional `fincloud_db` |
| 2 | `backend` | build `./backend` (Node 22 Alpine) | `127.0.0.1:5000` | REST API + JWT + S3 client + metrik |
| 3 | `minio` | `pgsty/minio` (kompatibel S3) | `127.0.0.1:9000`, `9001` | Object storage struk |
| 4 | `frontend` | build `./frontend` (Nginx Alpine) | internal `80` | SPA statis |
| 5 | `certs` | `alpine/openssl:3.3.3` | — | Generator sertifikat TLS (one-shot) |
| 6 | `nginx` | `nginx:alpine` | **`8080`**, **`8443`** | Edge proxy `/`, `/api/`, `/storage/` |
| 7 | `node-exporter` | `prom/node-exporter` | `127.0.0.1:9100` | Metrik host |
| 8 | `cadvisor` | `gcr.io/cadvisor/cadvisor` | `127.0.0.1:8081` | Metrik container |
| 9 | `prometheus` | `prom/prometheus` | `127.0.0.1:9090` | Scrape & TSDB 15 hari |
| 10 | `loki` | `grafana/loki` | `127.0.0.1:3100` | Agregasi log |
| 11 | `promtail` | `grafana/promtail` | — | Pengirim log container ke Loki |
| 12 | `grafana` | `grafana/grafana` | `127.0.0.1:3001` | Dashboard & visualisasi |

Hanya `nginx` (port `8080`/`8443`) yang terbuka ke jaringan. Service lain
di-bind ke loopback atau hanya ada di jaringan Docker internal
`cloud9-network`.

> **Catatan:** folder [`Cloud9/`](../Cloud9/docker-compose.yml) berisi lab
> terpisah (Nginx + MariaDB) yang **juga memakai port 8080**. Jangan
> dijalankan bersamaan dengan stack utama.

---

## 3. Tahap 0 — Verifikasi Pasca-Instalasi Docker

Jalankan di PowerShell (Windows) dari root repositori
`cloud9-fincloudApp`:

```powershell
docker --version
docker compose version
docker info
docker run --rm hello-world
```

**Checkpoint:**

- `docker --version` dan `docker compose version` mencetak versi (contoh:
  Docker `29.9.3`, Compose `v5.7.0`).
- `docker info` menampilkan blok `Server:` — artinya daemon aktif.
- `hello-world` mencetak `Hello from Docker!`.

Jika muncul pesan berikut, **daemon belum berjalan** (bukan berarti Docker
belum terpasang):

```text
failed to connect to the docker API at npipe:////./pipe/dockerDesktopLinuxEngine
```

Solusi: buka **Docker Desktop**, tunggu indikator kiri-bawah menjadi
**Engine running**, lalu ulangi `docker info`.

### 3.1 Pengaturan Docker Desktop yang Disarankan

| Setting | Nilai |
|---|---|
| Use the WSL 2 based engine | ✅ aktif |
| Resources → Memory | minimal **4 GB** (disarankan 6–8 GB) |
| Resources → CPUs | minimal 2 |
| General → Start Docker Desktop when you sign in | ✅ opsional |

Pastikan Docker Desktop memakai **Linux containers**, bukan Windows
containers (terlihat pada ikon tray). Jika WSL bermasalah, jalankan
`wsl --update` lalu restart Docker Desktop.

---

## 4. Tahap 1 — Siapkan File `.env`

Compose memakai interpolasi `${VAR:?pesan}`, sehingga stack **menolak start**
bila variabel wajib belum diisi. Tidak ada password yang di-hardcode di
`docker-compose.yml`.

```powershell
# Hanya jika .env belum ada
Copy-Item .env.example .env
notepad .env
```

Variabel wajib:

```dotenv
MARIADB_ROOT_PASSWORD=<acak>
DB_NAME=fincloud_db
DB_USER=webuser
MARIADB_PASSWORD=<acak>
DB_PASSWORD=<acak>          # HARUS SAMA dengan MARIADB_PASSWORD

JWT_SECRET=<acak 64 hex>

MINIO_ROOT_USER=<acak>
MINIO_ROOT_PASSWORD=<acak>
MINIO_ACCESS_KEY=<acak>     # HARUS SAMA dengan MINIO_ROOT_USER
MINIO_SECRET_KEY=<acak>     # HARUS SAMA dengan MINIO_ROOT_PASSWORD

GRAFANA_ADMIN_PASSWORD=<acak>
```

Aturan penting:

1. `MARIADB_PASSWORD` harus sama dengan `DB_PASSWORD` — user database dibuat
   MariaDB dari nilai pertama dan dipakai backend dari nilai kedua.
2. `MINIO_ACCESS_KEY` = `MINIO_ROOT_USER` dan `MINIO_SECRET_KEY` =
   `MINIO_ROOT_PASSWORD` — backend memakai kredensial root MinIO.
3. `.env` sudah masuk `.gitignore`; **jangan pernah commit**.

Generate secret acak di Windows tanpa OpenSSL:

```powershell
# 64 karakter hex — jalankan sekali per secret
-join ((1..32) | ForEach-Object { '{0:x2}' -f (Get-Random -Maximum 256) })
```

Di Git Bash/WSL/Linux: `openssl rand -hex 32`.

Kunci permission file (opsional, PowerShell):

```powershell
icacls .env /inheritance:r /grant:r "$env:USERNAME:(R,W)"
```

---

## 5. Tahap 2 — Validasi Konfigurasi (Tanpa Build)

```powershell
docker compose config --quiet
```

**Checkpoint:** tidak ada output dan exit code `0`. Jika gagal, pesan error
biasanya menyebut nama variabel `.env` yang masih kosong.

Untuk melihat hasil interpolasi lengkap:

```powershell
docker compose config
```

---

## 6. Tahap 3 — Build & Jalankan Stack

```powershell
docker compose up -d --build
```

Yang terjadi pada run pertama:

1. **Pull image** — MariaDB, Nginx, MinIO, OpenSSL, Node Exporter, cAdvisor,
   Prometheus, Loki, Promtail, Grafana.
2. **Build** `backend` (Node 22 Alpine, `npm ci --omit=dev`) dan `frontend`
   (copy SPA ke Nginx).
3. **Service `certs`** membuat self-signed certificate di
   `infra/nginx/certs/` — hanya jika `cloud9.crt`/`cloud9.key` belum ada.
4. **MariaDB** menjalankan `database/schema.sql` lalu `database/seed.sql` —
   **hanya saat volume masih kosong** (first init).
5. **Nginx edge** start setelah `certs` selesai
   (`condition: service_completed_successfully`).

Cek status:

```powershell
docker compose ps
```

**Checkpoint:**

| Service | Status yang Diharapkan |
|---|---|
| `cloud9-certs` | `Exited (0)` |
| `cloud9-mariadb` | `Up (healthy)` |
| `cloud9-nginx` | `Up (healthy)` |
| `cloud9-backend`, `minio`, `frontend` | `Up` |
| `prometheus`, `grafana`, `loki`, `promtail`, `node-exporter`, `cadvisor` | `Up` |

Jika ada yang masih `starting`, tunggu ±30 detik (MariaDB memakai
`start_period: 30s`) lalu ulangi `docker compose ps`.

Pantau log:

```powershell
docker compose logs -f                          # semua service
docker compose logs -f mariadb backend nginx    # service tertentu
# Ctrl+C keluar dari log; container tetap berjalan
```

---

## 7. Tahap 4 — Verifikasi End-to-End

### 7.1 Edge, API, dan Health

```powershell
# Health API lewat HTTP
Invoke-RestMethod http://localhost:8080/api/health

# Health API lewat HTTPS (sertifikat self-signed → pakai -k)
curl.exe -k https://localhost:8443/api/health

# Liveness Nginx
curl.exe -s http://localhost:8080/nginx-health

# Security headers + HSTS
curl.exe -k -I https://localhost:8443/
```

`/api/health` mengembalikan status API, koneksi MariaDB, dan MinIO.

### 7.2 URL Aplikasi & Tooling

| Layanan | URL | Keterangan |
|---|---|---|
| **Aplikasi (HTTPS)** | <https://localhost:8443> | Utama; terima peringatan self-signed (*Advanced → Proceed*) |
| **Aplikasi (HTTP)** | <http://localhost:8080> | Kompatibilitas & tooling |
| REST API | `http://localhost:8080/api` / `https://localhost:8443/api` | Via edge Nginx |
| Backend (debug) | `http://127.0.0.1:5000/api` | Loopback only |
| MinIO Console | <http://localhost:9001> | Login `MINIO_ROOT_USER` / `MINIO_ROOT_PASSWORD` |
| Grafana | <http://localhost:3001> | Login `GRAFANA_ADMIN_USER` / `GRAFANA_ADMIN_PASSWORD` |
| Prometheus | <http://localhost:9090> | Cek `/targets` — 4 job harus **UP** |
| cAdvisor | <http://localhost:8081> | Metrik container |
| Node Exporter | <http://127.0.0.1:9100/metrics> | Metrik host |
| Loki | <http://localhost:3100> | API log |

### 7.3 Akun Demo

Dibuat oleh `database/seed.sql`:

| Role | Email | Password |
|---|---|---|
| USER | `user@cloud9.local` | `password123` |
| ADMIN | `admin@cloud9.local` | `password123` |

> Upgrade dari versi lama? Database `fincloud_db` sengaja tidak diganti nama.
> Agar akun demo lama (`@fincloud.local`) bisa dipakai, jalankan migrasi sekali:
>
> ```bash
> docker compose exec -T mariadb mariadb -uroot -p"$MARIADB_ROOT_PASSWORD" \
>   < database/migrations/001-rebrand-cloud9.sql
> ```


### 7.4 Uji Fungsi Inti

1. Login → dashboard menampilkan kartu KPI dan grafik.
2. Tambah transaksi → unggah struk (gambar/PDF) → buka preview
   (`/storage/...` presigned URL).
3. Buka **Reports** → ekspor CSV.
4. Buka Grafana → dashboard **Cloud9 Overview** terisi.

### 7.5 E2E Otomatis

```powershell
node tests/e2e/transactions.e2e.mjs
```

Membutuhkan stack aktif; script membersihkan data ujinya sendiri. Detail ada
di [`tests/e2e/README.md`](../tests/e2e/README.md).

---

## 8. Tahap 5 — Operasional Harian

```powershell
# Nyalakan lagi tanpa rebuild
docker compose up -d

# Stop container & network (DATA TETAP aman di volume)
docker compose down

# Restart satu service
docker compose restart backend

# Rebuild setelah mengubah kode backend/frontend
docker compose up -d --build backend frontend nginx

# Masuk ke container
docker compose exec backend sh
docker compose exec mariadb mariadb -uwebuser -p fincloud_db

# Statistik resource real-time
docker stats

# Hapus container + SELURUH DATA (db, minio, prometheus, grafana, loki)
docker compose down -v
```

Perubahan pada file yang di-mount (`infra/nginx/*.conf`,
`infra/prometheus/*.yml`, dashboard Grafana) memerlukan restart service
terkait. Prometheus dapat reload tanpa restart:

```powershell
docker compose exec prometheus wget -qO- --post-data='' http://localhost:9090/-/reload
```

Backup & restore mengikuti [`23-sop-backup-recovery.md`](23-sop-backup-recovery.md):

```powershell
.\scripts\backup.ps1
.\scripts\restore.ps1 -Latest -VerifyOnly
```

---

## 9. Troubleshooting

| Gejala | Penyebab | Solusi |
|---|---|---|
| `failed to connect to the docker API ... dockerDesktopLinuxEngine` | Docker Desktop/daemon mati | Jalankan Docker Desktop, tunggu **Engine running** |
| `Set MARIADB_ROOT_PASSWORD in .env` saat `up` | `.env` kosong/tidak ada | Isi `.env`, ulangi Tahap 4–5 |
| `Bind for 0.0.0.0:8080 failed: port is already allocated` | Port dipakai proses lain atau lab `Cloud9/` | Cek `Get-NetTCPConnection -LocalPort 8080`; hentikan lab; atau ubah `NGINX_HTTP_PORT` |
| Login gagal setelah ganti password di `.env` | Password MariaDB hanya dibuat saat init volume | Non-produksi: `docker compose down -v` lalu `up -d`; atau `ALTER USER` manual |
| Tabel/data tidak ada | Volume lama sudah ada sehingga `schema.sql`/`seed.sql` tidak dijalankan ulang | `docker compose down -v` lalu `up -d` |
| Peringatan sertifikat di `https://localhost:8443` | Self-signed by design | *Advanced → Proceed*; untuk produksi ganti file di `infra/nginx/certs/` |
| Nginx gagal start, cert tidak ada | Service `certs` gagal / folder kosong | `Remove-Item infra\nginx\certs\cloud9.*` lalu `docker compose up -d certs nginx` |
| `502 Bad Gateway` dari Nginx | Backend belum siap / crash | `docker compose logs backend`; pastikan MariaDB `healthy` |
| Metrik container kosong di Grafana | cAdvisor perlu recreate setelah engine restart (Docker Desktop/containerd) | `docker compose up -d --force-recreate cadvisor` |
| Frontend menampilkan versi lama | Cache browser | Hard refresh `Ctrl+Shift+R` |
| Build backend gagal `npm ci` | `package-lock.json` tidak sinkron | `cd backend; npm install`, commit lockfile, rebuild |
| Docker Desktop lambat / WSL kehabisan RAM | Limit WSL default | Buat `%UserProfile%\.wslconfig` berisi `[wsl2]` + `memory=6GB`, lalu `wsl --shutdown` |

---

## 10. Reset Total & Uninstall

```powershell
# Reset stack + data Cloud9
docker compose down -v --remove-orphans

# Bersihkan image/container/cache global yang tidak terpakai (hati-hati)
docker system prune -a --volumes
```

Uninstall Docker Desktop (Windows): **Settings → Apps → Docker Desktop →
Uninstall**, lalu opsional `wsl --unregister docker-desktop`.

---

## 11. Checklist Akhir

- [ ] `docker info` menampilkan blok `Server`
- [ ] `.env` lengkap dan pasangan password/kredensial sudah benar
- [ ] `docker compose config --quiet` exit `0`
- [ ] `docker compose ps` → semua `Up`, MariaDB & Nginx `healthy`, certs `Exited (0)`
- [ ] `http://localhost:8080/api/health` OK
- [ ] `https://localhost:8443` dapat login dengan akun demo
- [ ] Upload struk + preview presigned URL berhasil
- [ ] Prometheus `/targets` UP dan Grafana menampilkan metrik
- [ ] `node tests/e2e/transactions.e2e.mjs` lulus

---

## 12. Referensi

- [`README.md`](../README.md) — gambaran arsitektur & endpoint API
- [`docker-compose.yml`](../docker-compose.yml) — definisi seluruh service
- [`infra/nginx/nginx.conf`](../infra/nginx/nginx.conf) — konfigurasi edge proxy
- [`23-sop-backup-recovery.md`](23-sop-backup-recovery.md) — backup & restore
- [`tests/e2e/README.md`](../tests/e2e/README.md) — panduan E2E test
