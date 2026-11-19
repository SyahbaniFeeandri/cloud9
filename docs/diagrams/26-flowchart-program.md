# Flowchart Program FinCloud (Cloud9)

Dokumen ini memvisualisasikan **alur program FinCloud** dari dua sudut pandang:

1. **Alur pengguna (end-to-end)** — perjalanan dari membuka aplikasi, autentikasi, hingga modul transaksi, laporan, profil, dan logout.
2. **Alur teknis satu request** — lapisan yang dilewati setiap panggilan API terproteksi (edge → backend → data → observability).

Semua node dan urutan langkah mengacu pada kode aktual: `frontend/js/{router,store,api,auth,dashboard,transactions,reports}.js`, `backend/src/middleware/auth.js`, `backend/src/routes/*`, dan `backend/src/utils/transactionValidation.js`.

> Diagram dibuat dengan Mermaid, sehingga bisa dirender langsung di GitHub, GitLab, VS Code (ekstensi Markdown Preview Mermaid), Obsidian, atau <https://mermaid.live>.

---

## 1. Alur Utama Program (End-to-End)

```mermaid
flowchart TD
    START(["Buka FinCloud<br/>http://localhost:8080"]) --> LOAD["Muat SPA<br/>Nginx → index.html + ES modules"]
    LOAD --> GUARD{"Token JWT<br/>ada & valid?"}
    GUARD -- "Tidak" --> LOGIN["#/login"]
    GUARD -- "Ya" --> DASH

    subgraph AUTH["🔐 1. Autentikasi"]
        direction TB
        LOGIN --> ACT{"Pilih aksi"}
        ACT -- "Login" --> API_LOGIN["POST /api/auth/login"]
        ACT -- "Demo 1-klik" --> API_LOGIN
        ACT -- "Daftar" --> API_REG["POST /api/auth/register"]

        API_REG --> REG_CHK{"Email sudah<br/>terdaftar?"}
        REG_CHK -- "Ya" --> REG_ERR["400 Email is already registered"] --> LOGIN
        REG_CHK -- "Tidak" --> REG_OK["bcrypt hash (10 rounds)<br/>INSERT users role USER"]
        REG_OK --> REG_AUDIT["Audit USER_REGISTER"]
        REG_AUDIT --> JWT_OK["Terbitkan JWT<br/>berlaku 7 hari"]

        API_LOGIN --> LOGIN_CHK{"Email ada &<br/>password cocok?"}
        LOGIN_CHK -- "Tidak" --> LOGIN_ERR["401 Invalid credentials<br/>audit FAILED_LOGIN + metrik"] --> LOGIN
        LOGIN_CHK -- "Ya" --> LOGIN_AUDIT["Audit USER_LOGIN"]
        LOGIN_AUDIT --> JWT_OK

        JWT_OK --> SESSION["Simpan token + profil<br/>di localStorage"] --> DASH
    end

    DASH["#/dashboard<br/>KPI, grafik, 5 transaksi terbaru"] --> NAV{"Menu sidebar"}

    NAV -- "Transaksi" --> TX
    NAV -- "Laporan" --> REP
    NAV -- "Profil" --> PROF
    NAV -- "Logout" --> OUT["Logout"]

    subgraph MOD_TX["💸 2. Modul transaksi"]
        direction TB
        TX["#/transactions"] --> TX_LIST["List + filter + cari + pagination"]
        TX_LIST --> TX_ACT{"Aksi"}
        TX_ACT -- "Tambah / ubah" --> FORM["Form transaksi"]
        FORM --> VALID{"Validasi tipe, amount > 0,<br/>tanggal nyata, kategori"}
        VALID -- "Gagal" --> TOAST["400 + toast error"] --> TX_LIST
        VALID -- "Lolos" --> WRITE["POST / PUT /api/transactions"]
        WRITE --> DB_TX[("MariaDB<br/>transactions")]
        DB_TX --> AUDIT_TX["Audit + metrik<br/>transactions_created_total"]
        AUDIT_TX --> REFRESH["Muat ulang dashboard"] --> TX_LIST
        TX_ACT -- "Hapus" --> DEL["DELETE /api/transactions/:id<br/>WHERE id + user_id"]
        DEL --> DB_TX
        TX_ACT -- "Struk" --> RECEIPT["Upload / lihat / hapus struk"]
        RECEIPT --> DB_RC[("MariaDB<br/>receipts")]
        RECEIPT --> MINIO[("MinIO<br/>bucket fincloud-receipts")]
    end

    subgraph MOD_REP["📈 3. Modul laporan"]
        direction TB
        REP["#/reports"] --> REP_FILTER["Pilih periode / tipe"]
        REP_FILTER --> REP_API["GET /api/reports/monthly<br/>GET /api/reports/category"]
        REP_API --> REP_AGG["Agregasi SUM / COUNT<br/>WHERE user_id = JWT.id"]
        REP_AGG --> REP_CALC["Net savings, savings ratio,<br/>rata-rata harian, cashflow"]
    end

    subgraph MOD_PROF["👤 4. Modul profil"]
        direction TB
        PROF["#/profile"] --> PROF_GET["GET /api/auth/profile"]
        PROF_GET --> PROF_EDIT{"Ubah nama / email?"}
        PROF_EDIT -- "Ya" --> PROF_PUT["PUT /api/auth/profile<br/>+ audit PROFILE_UPDATE"] --> PROF_VIEW
        PROF_EDIT -- "Tidak" --> PROF_VIEW["Tampilkan profil<br/>+ status sistem (ADMIN)"]
    end

    OUT --> OUT_API["POST /api/auth/logout"]
    OUT_API --> OUT_AUDIT["Audit USER_LOGOUT"] --> OUT_CLEAR["Hapus token + profil"] --> LOGIN

    NAV -. "role ADMIN" .-> ADMIN["Panel admin<br/>/api/admin/users<br/>/api/admin/audit-logs<br/>/api/admin/system-status"]

    classDef entry fill:#1A365D,stroke:#2B6CB0,stroke-width:2px,color:#FFFFFF;
    classDef ui fill:#2B6CB0,stroke:#1A365D,stroke-width:2px,color:#FFFFFF;
    classDef api fill:#2F855A,stroke:#1C4532,stroke-width:2px,color:#FFFFFF;
    classDef data fill:#DD6B20,stroke:#7B341E,stroke-width:2px,color:#FFFFFF;
    classDef decision fill:#6B46C1,stroke:#44337A,stroke-width:2px,color:#FFFFFF;
    classDef warn fill:#C53030,stroke:#742A2A,stroke-width:2px,color:#FFFFFF;
    classDef external fill:#4A5568,stroke:#2D3748,stroke-width:2px,color:#FFFFFF;

    class START entry;
    class LOAD,LOGIN,DASH,TX,TX_LIST,FORM,REP,REP_FILTER,PROF,PROF_GET,PROF_VIEW,OUT ui;
    class API_LOGIN,API_REG,REG_OK,REG_AUDIT,JWT_OK,SESSION,WRITE,AUDIT_TX,REFRESH,DEL,RECEIPT,REP_API,REP_AGG,REP_CALC,PROF_PUT,OUT_API,OUT_AUDIT,OUT_CLEAR api;
    class DB_TX,DB_RC,MINIO data;
    class GUARD,ACT,REG_CHK,LOGIN_CHK,NAV,TX_ACT,VALID,PROF_EDIT decision;
    class REG_ERR,LOGIN_ERR,TOAST warn;
    class ADMIN external;
```

### 1.1 Keterangan Simbol

| Bentuk | Arti |
|---|---|
| Stadium (rounded) | Titik mulai program |
| Persegi panjang | Proses / layar / endpoint |
| Belah ketupat | Keputusan (percabangan) |
| Silinder | Penyimpanan data (MariaDB / MinIO) |
| Garis putus-putus | Jalur opsional / khusus role tertentu |

### 1.2 Penjelasan Tahapan

| Tahap | Ringkasan | Sumber kode |
|---|---|---|
| Entry & guard | Hash router memilih rute; rute terproteksi tanpa token valid langsung diarahkan ke `#/login` | `frontend/js/router.js` |
| Autentikasi | Login/registrasi memanggil API, backend memverifikasi dengan bcrypt lalu menerbitkan JWT; registrasi langsung login | `frontend/js/auth.js`, `backend/src/routes/auth.js` |
| Dashboard | `GET /api/dashboard` mengembalikan total income/expense, saldo, top kategori, dan 5 transaksi terbaru | `frontend/js/dashboard.js`, `backend/src/routes/dashboard.js` |
| Transaksi | CRUD dengan validasi tipe, nominal, tanggal, dan kategori; semua query dibatasi `user_id` dari JWT | `frontend/js/transactions.js`, `backend/src/routes/transactions.js` |
| Laporan | Agregasi bulanan dan per kategori, lalu dihitung menjadi metrik finansial di sisi klien | `frontend/js/reports.js`, `frontend/js/finance.js` |
| Profil | Lihat/ubah nama & email sendiri; role tidak dapat diubah dari sini | `frontend/js/app.js`, `backend/src/routes/auth.js` |
| Logout | Audit `USER_LOGOUT`, lalu token dan profil dihapus dari `localStorage` | `frontend/js/app.js`, `backend/src/routes/auth.js` |
| Admin | Hanya role `ADMIN`; daftar user, audit log, dan status sistem | `backend/src/routes/admin.js` |

---

## 2. Lifecycle Satu Request API Terproteksi

Diagram ini memperlihatkan perjalanan satu panggilan API dari browser sampai response kembali, termasuk guard yang dapat menolak request.

```mermaid
flowchart TD
    B["Browser<br/>fetch + Authorization: Bearer JWT"] --> N["Nginx edge<br/>/api/ → backend:5000"]
    N --> X["Express<br/>CORS allowlist + JSON parser"]
    X --> M["authenticateToken<br/>(middleware)"]
    M --> D1{"Token ada &<br/>tanda tangan valid?"}
    D1 -- "Tidak ada token" --> E401["401 Access token required"] --> B
    D1 -- "Kedaluwarsa / rusak" --> E401B["401 Invalid or expired token"] --> B
    D1 -- "Ya" --> RT["Route handler<br/>transactions / reports / dashboard / admin"]
    RT --> RO{"Route khusus ADMIN?"}
    RO -- "Ya, role bukan ADMIN" --> E403["403 Forbidden"] --> B
    RO -- "Tidak / ADMIN" --> V{"Validasi payload<br/>& pagination"}
    V -- "Gagal" --> E400["400 + pesan validasi"] --> B
    V -- "Lolos" --> Q["Query ber-scope<br/>WHERE user_id = JWT.id"]
    Q --> DB[("MariaDB")]
    Q --> MO[("MinIO<br/>presigned URL")]
    DB --> RESP["JSON response"]
    MO --> RESP
    RESP --> OBS["Metrik Prometheus<br/>+ access log + audit trail"]
    OBS --> B

    classDef client fill:#2B6CB0,stroke:#1A365D,stroke-width:2px,color:#FFFFFF;
    classDef edge fill:#2F855A,stroke:#1C4532,stroke-width:2px,color:#FFFFFF;
    classDef check fill:#6B46C1,stroke:#44337A,stroke-width:2px,color:#FFFFFF;
    classDef data fill:#DD6B20,stroke:#7B341E,stroke-width:2px,color:#FFFFFF;
    classDef deny fill:#C53030,stroke:#742A2A,stroke-width:2px,color:#FFFFFF;

    class B client;
    class N,X,M,RT,Q,RESP,OBS edge;
    class D1,RO,V check;
    class DB,MO data;
    class E401,E401B,E403,E400 deny;
```

### 2.1 Matriks Guard & Response

| Kondisi | Status | Pesan / perilaku |
|---|---|---|
| Tanpa header `Authorization` | `401` | `Access token required` |
| Token tidak valid / kedaluwarsa | `401` | `Invalid or expired token` → frontend menghapus sesi dan kembali ke `#/login` |
| Role tidak sesuai pada route admin | `403` | `Forbidden: requires one of the following roles: [ADMIN]` |
| Payload transaksi tidak valid | `400` | Pesan validasi spesifik (mis. `Amount must be a positive number`) |
| Resource bukan milik user | `404` | `Transaction not found` (bukan `403`, agar keberadaan data tidak bocor) |
| Sukses | `200` / `201` | JSON `{ success: true, ... }` |

> Catatan: error `403` hanya dipakai untuk masalah **izin role**, sedangkan sesi bermasalah selalu `401`. Pemisahan ini membuat frontend dapat membedakan "login ulang" dari "tidak punya akses".

---

## 3. Alur Bukti Transaksi (Receipt)

Alur paling kompleks di program ini karena melibatkan database **dan** object storage. Prinsipnya: **objek baru diunggah lebih dulu, baris database ditukar secara atomik, objek lama dihapus terakhir**.

```mermaid
flowchart TD
    U["Pengguna memilih file struk"] --> C1{"MIME & ukuran valid?<br/>JPG / PNG / WEBP / PDF ≤ 10 MB"}
    C1 -- "Tidak" --> E1["400 + metrik upload gagal"]
    C1 -- "Ya" --> OWN{"Transaksi milik user?"}
    OWN -- "Tidak" --> E2["404 Transaction not found or unauthorized"]
    OWN -- "Ya" --> UP["PutObject ke MinIO<br/>receipts/{userId}/{txId}-{ts}-{nama}"]
    UP --> TXN["BEGIN transaksi DB"]
    TXN --> DELOLD["DELETE receipts lama"]
    DELOLD --> INS["INSERT receipts baru<br/>(object_key, filename, tipe, ukuran)"]
    INS --> COMMIT{"Commit sukses?"}
    COMMIT -- "Tidak" --> RB["ROLLBACK + hapus objek baru"] --> E3["500 error"]
    COMMIT -- "Ya" --> OLDOBJ["Hapus objek lama<br/>(best-effort)"]
    OLDOBJ --> AUD["Audit RECEIPT_UPLOAD<br/>+ metrik byte terunggah"]
    AUD --> URL["Kembalikan presigned URL<br/>default 3600 detik"]
    URL --> VIEW["Browser GET /storage/...<br/>Nginx strip prefix → MinIO"]

    classDef user fill:#2B6CB0,stroke:#1A365D,stroke-width:2px,color:#FFFFFF;
    classDef proc fill:#2F855A,stroke:#1C4532,stroke-width:2px,color:#FFFFFF;
    classDef check fill:#6B46C1,stroke:#44337A,stroke-width:2px,color:#FFFFFF;
    classDef data fill:#DD6B20,stroke:#7B341E,stroke-width:2px,color:#FFFFFF;
    classDef err fill:#C53030,stroke:#742A2A,stroke-width:2px,color:#FFFFFF;

    class U,VIEW user;
    class UP,TXN,DELOLD,INS,OLDOBJ,AUD,URL,RB proc;
    class C1,OWN,COMMIT check;
    class E1,E2,E3 err;
```

### 3.1 Aturan Penting

| Aspek | Aturan |
|---|---|
| Format | `image/jpeg`, `image/png`, `image/webp`, `application/pdf` |
| Ukuran | Maksimum 10 MB (multipart), edge Nginx membatasi body 12 MB |
| Kepemilikan | Dicek dengan `WHERE id = ? AND user_id = ?` sebelum upload |
| Konsistensi | Upload objek → transaksi DB → hapus objek lama; gagal DB berarti rollback + objek baru dihapus |
| Akses file | Bucket privat; browser hanya memakai presigned URL berumur terbatas |
| Jumlah bukti | Satu bukti aktif per transaksi (baris lama diganti) |

---

## 4. Referensi

| Diagram | Fokus | File sumber |
|---|---|---|
| 1 | Alur pengguna & fitur | `frontend/js/router.js`, `auth.js`, `dashboard.js`, `transactions.js`, `reports.js`, `store.js` |
| 2 | Request lifecycle & guard | `infra/nginx/fincloud-locations.conf`, `backend/src/server.js`, `middleware/{auth,cors}.js`, `routes/*` |
| 3 | Bukti transaksi | `backend/src/routes/transactions.js`, `backend/src/config/storage.js`, `infra/nginx/*` |

Dokumen terkait:

- [`../25-infrastruktur-finansial-dan-komputasi-cloud.md`](../25-infrastruktur-finansial-dan-komputasi-cloud.md) — penjelasan infrastruktur finansial & komputasi cloud
- [`06-arsitektur-sistem.md`](06-arsitektur-sistem.md) — arsitektur sistem & tier deployment
- [`05-erd-draft.md`](../05-erd-draft.md) — model data relasional
