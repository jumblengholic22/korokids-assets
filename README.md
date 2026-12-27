# korokids-assets

Gudang **aset publik** untuk penjadwalan konten `@korokids.id` lewat **Repliz MCP** — menggantikan upload manual lewat BrowserOS neo.

## Kenapa repo ini dipakai
`repliz_create_schedule` menerima `medias[].url` berupa URL publik. File di repo ini diakses lewat:

```
https://raw.githubusercontent.com/jumblengholic22/korokids-assets/main/<path>
```

Sehingga tidak perlu add-on **Storage** Repliz dan tidak perlu upload lewat browser.

## Isi
- `manifest.json` — daftar jadwal, caption, VO, jam tayang UTC, status, dan path media per slot.
- `week1/` — aset Pagi & Story Minggu 1 (28 Des 2026 – 3 Jan 2027), nama file ASCII agar URL raw rapi.
- `reels/` — 7 Reels Minggu 1 (15 dtk, 1080×1920) lengkap dengan audio VO Bahasa Indonesia + thumbnail.

## Alur publish
1. Salin aset siap tayang ke `week< N >/day< NN >_< slot >/` dengan nama file ASCII (tanpa spasi/karakter non-ASCII).
2. Tambahkan entri di `manifest.json` (`scheduleAt` dalam UTC = WIB − 7 jam).
3. `./push.sh` (atau `git add . && git commit -m "week N: ..." && git push`)
4. Baca URL raw dari manifest, lalu panggil `repliz_create_schedule` (atau `repliz_update_schedule` untuk revisi).
5. Verifikasi dengan `repliz_list_schedules`.

## Generator Reels & TTS lokal
- `../06_Reels/make_reel.py --out <mp4> --config ../06_Reels/configs/<reel>.json` — render motion 15 dtk dari aset `week1/`.
- `../06_Reels/add_vo.py` — generate VO per scene (5 dtk/scene) memakai **Piper 1.9.2** offline dengan suara `id_ID-news_tts-medium`, lalu mux audio ke MP4.
- Instalasi user-space (tanpa sudo): `uv` di `~/.local/bin/uv`, venv `~/.local/opt/tts-venv`, model di `~/.local/opt/piper/`.
- Musik berlisensi ditempel saat scheduling lewat `additionalInfo.music` (Repliz Music & Research); volume `video: 100, music: 30` agar VO tetap terdengar.

## Keamanan
Repo ini **publik** — hanya boleh berisi aset marketing yang memang boleh dilihat orang lain.
**Jangan** taruh `99_Lainnya/` (data siswa/GTK), `Leads_Korokids.xlsx`, `Tracking_Strategi_302.xlsx`, atau file kredensial di sini.
