# korokids-assets

Gudang **aset publik** untuk penjadwalan konten `@korokids.id` lewat **Repliz MCP** — menggantikan upload manual lewat BrowserOS neo.

## Kenapa repo ini dipakai
`repliz_create_schedule` menerima `medias[].url` berupa URL publik. File di repo ini diakses lewat:

```
https://raw.githubusercontent.com/jumblengholic22/korokids-assets/main/<path>
```

Sehingga tidak perlu add-on **Storage** Repliz dan tidak perlu upload lewat browser.

## Isi
- `manifest.json` — daftar jadwal, caption, jam tayang UTC, status, dan path media per slot.
- `week1/` — aset Pagi & Story Minggu 1 (28 Des 2026 – 3 Jan 2027), nama file ASCII agar URL raw rapi.

## Alur publish
1. Salin aset siap tayang ke `week< N >/day< NN >_< slot >/` dengan nama file ASCII (tanpa spasi/karakter non-ASCII).
2. Tambahkan entri di `manifest.json` (`scheduleAt` dalam UTC = WIB − 7 jam).
3. `./push.sh` (atau `git add . && git commit -m "week N: ..." && git push`)
4. Baca URL raw dari manifest, lalu panggil `repliz_create_schedule` (atau `repliz_update_schedule` untuk revisi).
5. Verifikasi dengan `repliz_list_schedules`.

## Keamanan
Repo ini **publik** — hanya boleh berisi aset marketing yang memang boleh dilihat orang lain.
**Jangan** taruh `99_Lainnya/` (data siswa/GTK), `Leads_Korokids.xlsx`, `Tracking_Strategi_302.xlsx`, atau file kredensial di sini.
