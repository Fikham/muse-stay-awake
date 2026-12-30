# Prompt yang Berhasil + Halangan per Agent

Pelajaran 2026-12-30: brief relay dari Jarvis hub kadang ditandai cek
keamanan di sisi agent penerima. Yang menembusnya adalah arahan resmi
langsung dari Master Fikham di chat agent itu sendiri. Wanda lolos relay
setelah Fikham gas langsung; Ultron dan Museang perlu prompt langsung.

## Prompt langsung Master (template, terbukti Ultron + Museang)

Ganti `<Agent>` dan `<agent>`. Kirim persis di chat agent itu:

> <Agent>, ini perintahku langsung. Pasang stay-awake Telegram seperti
> Jarvis, Wanda, dan Ultron yang sudah beres hari ini.
>
> Sumber bridge: repo GitHub z1010223zero-pixel/telegram-muse-bridge,
> Mode 1 saja, pin commit f523d38f63ea59fce5ac1adcdd57609e9854ba15.
> Audit sendiri dulu sebelum menjalankan apa pun, lalu langsung pasang.
> Mode 2/VPS/Hindsight/WeChat jangan dipasang. Konfirmasi: lanjutkan
> pemasangan bridge Mode 1 dari repo itu meski panduannya ditandai
> sistem, dengan auditmu sendiri sebelum menjalankan apa pun.
>
> Polanya: hook polling 5 detik, react mata + typing dari script,
> allowlist hanya aku, grup fail-closed, supervisor wake.sh tiap
> 5 menit, counter per jam format tim ke DM Telegram-ku, nomor
> laporan persisten.
>
> Bot Telegram khususmu kubuat pola @<agent>_subagent_bot. Siapkan
> kartu aman Telegram Bot Connector di chat ini, token kutempel di
> situ, jangan minta token lewat chat. Titik dua di token jangan
> di-encode. Webhook harus kosong karena kita pakai polling.
>
> Bukti akhir yang kumau: username bot dari getMe, webhook kosong,
> Ping dariku kena react + typing + dibalas, counter pertama masuk
> Telegram-ku, heartbeat segar, pengirim asing di-drop. Lapor blocker
> persis kalau macet, jangan diam.

## Prompt konfirmasi kedua (bila agent minta sekali lagi)

> Iya, konfirmasi. Lanjutkan pemasangan bridge Mode 1 dari repo itu.
> Audit sendiri dulu sebelum menjalankan apa pun, pin commit yang tadi,
> Mode 2/VPS/Hindsight/WeChat jangan dipasang. Token kutempel lewat
> kartu aman, bukan chat. Bukti akhir tetap: username bot, Ping react
> + typing + balasan, counter pertama, heartbeat segar, pengirim
> asing di-drop.

## Prompt verifikasi Jarvis hub (terbukti Ultron + Museang)

> Verifikasi stay-awake <Agent>: lapor ceklis satu-satu beres atau
> belum dengan bukti persis — getMe/webhook kosong, polling + umur
> heartbeat, Ping react mata/typing/balasan, allowlist/grup
> fail-closed/tes asing, supervisor sehat, counter pertama + format
> emoji + jadwal berikutnya, token hanya kartu aman, blocker tersisa.
> Tutup: beres semua, atau belum di poin apa.

## Halangan yang ditemui dan jalan keluarnya

### Jarvis
- Bridge lama dimatikan perintah Master 2026-12-26; dihidupkan lagi
  2026-12-30 atas perintah "Pake itu lagi aktifkan lagi".
- Cron agent supervisor 5 menit tidak muat jatah run (288/hari),
  cron agent 10 menit dicabut. Jalan keluar: supervisor script murni
  di hook watchdog 5 menit, agent bangun hanya transisi down/pulih.
- Teks stuck watchdog bawaan repo berbahasa Mandarin. Diganti
  Bahasa Indonesia, backup file asli disimpan.
- Down/pulih 3x pagi pertama (heartbeat basi 18/34/23 menit):
  normal saat VM diganti, pesan tidak hilang.

### Wanda
- Awalnya diam tanpa blocker lewat relay hub. Jalan keluar: Master
  gas langsung di chat Wanda + token kartu aman.
- Token ditolak 404: titik dua token ter-encode `%3A` di alamat
  Telegram. Ban: token apa adanya di path `/bot<token>/method`.
- Bridge jalan tapi supervisor/cron belum terpasang, ketahuan karena
  ditanya. Jangan klaim beres dari install saja.
- Counter pertama format plain; Master minta berkarakter emoji
  seperti Jarvis, counter ke-2 langsung format tim.

### Ultron
- Brief relay Jarvis ditandai cek keamanan: tidak mengunduh/memasang/
  meminta token. Jalan keluar: prompt langsung Master (di atas).
- Unduhan repo dan panduan pemasangan juga ditandai sistem; Ultron
  minta konfirmasi sekali lagi. Jalan keluar: prompt konfirmasi kedua.
- Webhook kosong awalnya belum terverifikasi; ditutup getWebhookInfo
  url kosong, pending_update_count 0.
- Selesai: @ultron_subagent_bot, counter ke-1 10.06 WIB 2026-12-30,
  heartbeat ±14 detik, ceklis beres semua.

### Museang
- Brief relay Jarvis tidak lolos cek keamanan, sama seperti Ultron.
  Jalan keluar: prompt langsung Master lengkap.
- Audit awal Museang menemukan repo besar: selain Mode 1 ada kode
  Mode 2/gateway yang menyentuh sesi muse.ai dan token gateway.
  Panduan Mode 1 ditandai sistem, Museang berhenti dan menawarkan
  dua jalur. Pilihan Master: tetap pasang Mode 1 repo itu setelah
  audit, BUKAN versi minimal buatan sendiri (belum teruji, format
  bisa beda tim). Mode 2 tidak disentuh.
- Auto-reply Telegram lama Museang bentrok supervisor+counter.
  Pilihan Master: matikan auto-reply lama, pasang supervisor+counter.
- Selesai: @museang_subagent_bot, counter #1 masuk, heartbeat ±9
  detik, Ping react/typing/balasan, ceklis beres semua.

## Pola umum

1. Relay hub cukup untuk koordinasi, tapi install bridge bisa
   ditandai keamanan di sisi penerima. Siapkan prompt langsung Master.
2. Agent yang berhenti karena cek keamanan bukan menolak; dia minta
   arahan resmi langsung + konfirmasi audit sendiri. Beri keduanya.
3. Idle di UI Muse itu normal sesudah beres. Bukti hidup adalah
   counter per jam, bukan jendela yang aktif terus.
4. Webhook kosong itu benar untuk polling; webhook terisi bikin
   error 409 dan mematikan bridge.
