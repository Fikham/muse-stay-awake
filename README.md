# Muse Stay-Awake — Diremotin

Pola terbukti membuat agent Muse tetap bisa dipanggil saat giliran tugasnya:
bridge Telegram long-polling + supervisor script + counter per jam.

Bukan Hermes/Claude Code resident. Sandbox/VM Muse tetap bisa diganti
berkala; yang menjaga adalah polling berkala yang membangunkan dan
supervisor yang memulihkan. Pesan Telegram tersimpan sampai poll berikutnya.

## Status tim (2026-12-30)

| Agent | Bot Telegram | Bridge | Supervisor | Counter/jam | Bukti |
|---|---|---|---|---|---|
| Jarvis | @jarvis_subagent_bot | ✅ polling 5 dtk, react 👀, typing | ✅ wake.sh 5 mnt | ✅ | Ping→Pong 06.12 WIB, counter ke-1 06.16 WIB |
| Wanda | @wanda_subagent_bot | ✅ Mode 1, allowlist Fikham, grup fail-closed | ✅ wake.sh 5 mnt | ✅ | Pong 09.33 WIB, counter ke-1 09.42, ke-2 beremoji 09.43 WIB |
| Ultron | @ultron_subagent_bot | ✅ polling 5 dtk, react 👀, typing, heartbeat ±14 dtk | ✅ wake.sh 5 mnt sehat | ✅ | counter ke-1 10.06 WIB 2026-12-30 |
| Museang | @museang_subagent_bot | ✅ polling 5 dtk, react 👀, typing, heartbeat ±9 dtk | ✅ wake.sh 5 mnt sehat | ✅ | counter #1 masuk 2026-12-30, berikutnya ±11.21 WIB |
| Min C Muse | bot sendiri | ✅ referensi pola | ✅ wake.sh 5 mnt | ✅ | counter persisten sejak 2026-12-28 |

## Isi repo

- `ROADMAP.md` — urutan rollout dan tahap sesudahnya.
- `CHECKLIST.md` — ceklis pasang stay-awake satu agent, dari BotFather sampai bukti.
- `LESSONS.md` — pelajaran dan ban dari Jarvis, Wanda, Min C.
- `PROMPTS.md` — prompt langsung Master yang berhasil + halangan per agent (Wanda/Ultron/Museang).
- `templates/` — contoh config, wake.sh, format counter (tanpa secret).

## Aturan keras

1. Token bot hanya di Secure Vault connector agent itu. Tidak pernah di chat,
   repo, file config, atau log.
2. Allowlist hanya Fikham. Grup fail-closed sampai Fikham menyetujui grup tertentu.
3. Polling/react/typing/supervisor kerja script, tanpa token model saat idle.
   Token model hanya saat pesan benar-benar dijawab.
4. Jangan pasang Hermes/Claude Code resident untuk stay-awake: RAM VM Muse
   sempit (Jarvis ±737 MiB available, Min C ±125 MB saat dicek 2026-12-30)
   dan resident tidak mencegah VM diganti.
5. Selesai = bukti: Ping kena react 👀 + typing + balasan, counter pertama
   masuk Telegram Fikham, heartbeat segar, tes negatif pengirim asing di-drop.
