# Ceklis Pasang Stay-Awake Satu Agent Muse

Salin ceklis ini per agent. Ganti `<agent>` dan `<bot>`.
Contoh jadi: Wanda @wanda_subagent_bot, 2026-12-30.

## 0. Persiapan (Fikham)

- [ ] Siapkan prompt langsung Master dari `PROMPTS.md`: brief relay hub
      bisa ditandai cek keamanan di sisi agent (terjadi di Ultron dan
      Museang), arahan resmi langsung Master yang menembusnya.

- [ ] Fikham buat bot di BotFather: nama `<Agent> Subagent`,
      username `@<agent>_subagent_bot`.
- [ ] Fikham `/start` ke bot dari Telegram-nya (bot hidup, chat pribadi ada).
- [ ] Token TIDAK dikirim lewat chat. Siapkan untuk kartu aman di chat agent.

## 1. Token jalur aman (agent)

- [ ] Sambungkan Telegram Bot Connector di akun agent itu.
- [ ] Fikham tempel token persis dari BotFather di kartu aman:
      format `angka:rangkaian`, tanpa `@username`, tanpa awalan `bot`,
      tanpa spasi depan/belakang.
- [ ] Verifikasi `getMe` lolos, username cocok.
- ⚠️ Ban: tanda titik dua di token JANGAN di-encode (`%3A`) saat ditempel
  ke alamat Telegram — penyebab 404 Wanda. Path: `/bot<token>/method` apa adanya.
- [ ] Webhook kosong (polling, bukan webhook).

## 2. Bridge long-polling

- [ ] Audit repo bridge sebelum pasang: `z1010223zero-pixel/telegram-muse-bridge`,
      Mode 1 saja, pin commit `f523d38f63ea59fce5ac1adcdd57609e9854ba15`.
      Mode 2/VPS/Hindsight/WeChat tidak dipasang.
- [ ] Hook polling tiap 5 detik, `getUpdates` timeout 25 detik,
      `flock` anti-poller-ganda (cegah 409), offset `update_id+1`.
- [ ] React 👀 (`setMessageReaction`) + typing dari script SEBELUM LLM,
      best-effort, tanpa token model.
- [ ] Allowlist hanya ID Telegram Fikham. Pengirim lain di-drop diam.
- [ ] Grup fail-closed: daftar grup diizinkan kosong sampai Fikham ACC.
- [ ] Stuck watchdog teks Bahasa Indonesia (ban teks Mandarin bawaan repo):
      "⏳ Pesan ini agak lama kuproses, aku masih jalan. Kalau di aplikasi
      Muse ada pop-up izin yang menunggu kamu, klik saja biar lanjut."
- [ ] Dry-run hook bersih, heartbeat file segar.

## 3. Supervisor wake.sh (5 menit)

- [ ] Script murni (bukan cron agent — jatah run tidak muat 288/hari):
      cek umur heartbeat, sehat <600 detik, diam saat sehat.
- [ ] Hook watchdog tiap 300 detik menjalankan wake.sh; agent hanya
      dibangunkan transisi down/pulih untuk menghidupkan lagi hook
      bridge/watchdog, tunggu ±40 detik, cek ulang, lapor pulih/gagal total.
- [ ] State + log down/pulih tertulis (heartbeat basi belasan–puluhan
      menit itu normal saat VM diganti; pesan tidak hilang).

## 4. Counter per jam

- [ ] Cron tiap 1 jam dari sandbox start (bukan jam dinding).
- [ ] Nomor laporan persisten di file state, naik 1 tiap terkirim,
      tidak reset saat sandbox diganti.
- [ ] Format tim berkarakter emoji, contoh Wanda:
      `😎 Cron Wanda (tiap 1 jam) — laporan ke-2`
      `👑 Umur sandbox Wanda: 0 hari 1 jam 2 menit`
      `🔄 Sandbox start: 2026-12-30 01:40 UTC`
      `⏰ Estimasi notifikasi berikutnya: 2026-12-30 10:43 WIB`
- [ ] Dikirim DM Telegram Fikham dari bot agent itu, bukan grup.
- [ ] Lapor chat utama hanya bila kirim gagal.

## 5. Bukti beres (semua wajib)

- [ ] Fikham kirim `Ping` → react 👀 + typing + balasan Pong.
      (Ping pertama sebelum install terlewat poll awal = normal,
      poll awal melewati pesan lama.)
- [ ] Counter pertama masuk Telegram Fikham.
- [ ] Heartbeat segar, doctor OK, Telegram API reachable.
- [ ] Tes negatif: DM pengirim asing di-drop, grup tidak dibalas.
- [ ] Lapor ke Jarvis hub: bot, bukti di atas, blocker persis bila ada.
      Diam tanpa blocker = pola macet, Fikham tegur langsung di chat agent.

## 6. Sesudah beres

- [ ] Update tabel status README repo ini + board pabrik.
- [ ] Lanjut agent berikutnya sesuai ROADMAP.
