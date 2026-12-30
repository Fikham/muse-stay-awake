# Pelajaran Stay-Awake (Jarvis, Wanda, Min C)

## Yang sebenarnya menjaga agent tetap bisa dipanggil

- Bukan VM yang tidak pernah mati. Sandbox Muse diganti/dibangunkan
  ulang berkala — uptime VM Min C cuma 59 menit saat dicek, Jarvis
  6 menit. Counter per jam terlihat panjang karena file counter
  persisten menghitung sejak awal, bukan uptime tanpa putus.
- Yang bekerja: bridge Telegram long-polling 5 detik (berkala
  membangunkan) + supervisor wake.sh 5 menit (memulihkan yang mati)
  + counter per jam (bukti hidup yang terlihat Fikham).
- Heartbeat basi belasan–puluhan menit saat VM diganti itu normal
  (Jarvis down/pulih 3x pagi 2026-12-30: 18, 34, 23 menit).
  Pesan Telegram tidak hilang, keambil poll berikutnya; react/balasan
  bisa telat selama tidur.

## Ban (kesalahan yang tidak boleh terulang)

1. **Jangan Hermes/Claude Code resident** untuk stay-awake. RAM VM
   sempit (Jarvis ±737 MiB available, Min C ±125 MB, 2026-12-30),
   resident berebut RAM dan tidak mencegah VM diganti. Hermes Min C
   pun ikut mati saat VM diganti, dihidupkan lagi supervisor.
2. **Jangan cron agent tiap 5 menit** untuk supervisor: 288 run/hari
   melebihi jatah run terjadwal. Supervisor = script murni di hook
   watchdog; agent bangun hanya transisi down/pulih.
3. **Jangan encode titik dua token** (`%3A`) di alamat Telegram —
   404 Wanda. Token apa adanya di path `/bot<token>/method`,
   dan token hanya di Secure Vault, tidak pernah di chat/repo/log.
4. **Jangan klaim beres dari install saja.** Wanda sempat bridge jalan
   tapi supervisor/cron belum terpasang — ketahuan karena ditanya.
   Beres = Ping react+typing+balas, counter pertama, heartbeat segar,
   tes negatif.
5. **Jangan diam tanpa blocker.** Delegasi lewat hub bisa macet kartu
   ACC di chat agent itu sendiri; relay Jarvis tidak selalu cukup.
   Agent lapor blocker persis, atau Fikham tegur langsung di chat-nya.
   Wanda baru jalan setelah Fikham gas langsung + token kartu aman.
6. **Teks bawaan repo komunitas diganti Bahasa Indonesia** sebelum
   dipakai (stuck watchdog Jarvis sempat berbahasa Mandarin).
7. **Audit + pin commit repo bridge** sebelum pasang, Mode 1 saja.
   Jangan pasang Mode 2/VPS/komponen lain tanpa audit dan ACC.

## Pola delegasi yang terbukti

- Fikham arahkan ke Jarvis (hub), Jarvis brief satu agent, agent
  kerjakan dan lapor bukti ke Jarvis, Jarvis verifikasi dan lapor
  Fikham. Detail teknis dibagikan per agent atas ACC Fikham sekali
  jalan; aturan berbagi umum tiap agent tidak berubah karenanya.
- Rollout satu-satu: Wanda terbukti dulu, baru Ultron, lalu Museang.
  Persiapan full dulu, baru pabrik satu konteks dan night shift.

- Detail prompt berhasil dan halangan tiap agent ada di `PROMPTS.md`.
