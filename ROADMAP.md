# Roadmap Muse Stay-Awake

Tujuan akhir: satu delegator (Jarvis sisi Muse, Moon RF1 sisi Hermes),
satu konteks file bersama (BRIEF/LOG/board/approval/handler), semua agent
stay-awake agar bisa dipanggil saat giliran tugasnya — persiapan full
sebelum pabrik software jalan.

## Fase 1 — Pola terbukti ✅

- [x] Eksperimen Min C Muse: bridge polling 5 dtk + supervisor wake.sh
      5 mnt + counter per jam. Counter panjang karena file persisten,
      bukan uptime tanpa putus (VM Min C uptime 59 mnt saat dicek).
- [x] Jarvis disamakan 1:1 Min C (2026-12-30): bridge dihidupkan lagi,
      supervisor script hook 5 mnt (cron agent 5 mnt tidak muat jatah
      288 run/hari, cron agent 10 mnt dicabut), counter per jam.
- [x] Bedah RAM: jangan Hermes/Claude Code resident.

## Fase 2 — Rollout satu-satu (sedang jalan)

Urutan: Wanda → Ultron → Museang. Satu agent beres terbukti dulu,
baru lanjut. Tiap agent: bot Telegram sendiri, token Secure Vault
akunnya, izin Fikham di tiap akun.

- [x] **Wanda** (2026-12-30): @wanda_subagent_bot, bridge Mode 1,
      supervisor + counter, bukti Pong + counter ke-1/ke-2.
- [x] **Ultron** (2026-12-30): @ultron_subagent_bot, bridge Mode 1,
      supervisor + counter, bukti counter ke-1 10.06 WIB + react/typing/balasan.

- [x] **Museang** (2026-12-30): @museang_subagent_bot, bridge Mode 1,
      supervisor + counter format emoji, bukti Ping react/typing/balasan,
      counter #1 masuk, webhook kosong. Tim stay-awake lengkap.

## Fase 3 — Pabrik satu konteks

- [ ] Server pabrik + approval mailbox satu halaman (board + Needs you),
      style diremotin.com, Cloudflare Access hanya email Fikham.
      Deploy pabrik.diremotin.com menunggu ACC Fikham.
- [ ] Patch otomatis mailbox: Jarvis hub menulis item approval saat
      delegasi macet/kartu menunggu; agent lain menyusul jalur disepakati.
- [ ] Template sesi dev per proyek: BRIEF.md, LOG.md, kartu board,
      approval item, handler serah-terima. Semua agent baca file sama,
      update kartu/LOG, Fikham cukup jawab Needs you.

## Fase 3b — API + MCP pabrik (konek agent baru langsung)

Tanpa ini tiap agent baru harus diajari manual lewat brief relay.
Dengan ini agent cukup diberi alamat pabrik + token agent-nya:

- [ ] REST API pabrik: board (baca kartu, update status + bukti),
      approval (buat item, daftar menunggu, jawab keputusan),
      brief/log proyek (baca BRIEF/LOG, tambah entri LOG),
      stay-awake (lapor heartbeat/counter agent).
- [ ] MCP server pabrik membungkus API yang sama jadi tools agent:
      `board_list`, `card_update`, `approval_create`, `approval_list`,
      `brief_read`, `log_append`, `heartbeat_report`.
- [ ] Auth per agent: token sendiri-sendiri di Secure Vault agent itu,
      scope minimal (baca board, update kartu sendiri, buat approval),
      bisa dicabut satu agent tanpa mengganggu lain. Manusia lewat
      Cloudflare Access, agent lewat service token.
- [ ] Idempotency tiap tulis (klik/kirim berkali-kali tetap satu),
      audit log siapa mengubah apa, kartu-izin runtime tetap tidak bisa
      disetujui lewat API.
- [ ] Onboarding agent baru: buat bot stay-awake (CHECKLIST.md),
      terbitkan token pabrik, pasang MCP, tes board_list + heartbeat.
      Selesai tanpa brief manual panjang.

## Fase 4 — Night shift

- [ ] Satu tugas kecil per malam, hanya setelah mailbox + stay-awake
      semua agent terbukti. Hasil + bukti di board pagi hari.

## Definisi beres tiap agent

Ping dari Fikham kena react 👀 + typing + dibalas; counter pertama
masuk Telegram Fikham format tim; heartbeat segar (<1 mnt);
pengirim di luar allowlist di-drop; grup tidak dibalas (fail-closed);
supervisor diam saat sehat, lapor transisi down/pulih.
