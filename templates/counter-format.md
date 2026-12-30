# Format counter per jam (tim Diremotin)

😎 Cron <Agent> (tiap 1 jam) — laporan ke-<N>
👑 Umur sandbox <Agent>: <D> hari <H> jam <M> menit
🔄 Sandbox start: <YYYY-MM-DD HH:MM> UTC
⏰ Estimasi notifikasi berikutnya: <YYYY-MM-DD HH:MM> WIB

- N: counter persisten di file state, naik 1 tiap laporan terkirim,
  tidak reset saat sandbox diganti.
- Umur/start mengikuti sandbox saat ini; estimasi = laporan ini + 1 jam (WIB).
- Kirim DM Telegram Fikham dari bot agent itu. Lapor chat utama hanya bila gagal.
