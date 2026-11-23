# Audit UI MindCase

Kerangka: skill **ui-audit** (tommygeoco, berdasarkan *Making UX Decisions*): Visual Hierarchy, Visual Style, Accessibility, ditambah Forms, Navigation, Usability, dan Onboarding karena aplikasi punya form dan alur multi-layar.

**Metode dan batasan.** Audit statis atas kode Dart (repo `uti52/MindCase` dan layar game yang saya buat). Rasio kontras dihitung dengan rumus WCAG. Aplikasi belum dijalankan di perangkat, jadi tidak ada uji pembaca layar, uji ukuran font sistem, atau uji layar kecil. Itu perlu dilakukan setelah `flutter run`.

Keterangan: **K** = kritis, **T** = tinggi, **S** = sedang, **R** = rendah.

## 1. Visual Style (konsistensi tema)

| # | Temuan | Tingkat | Perbaikan |
|---|---|---|---|
| 1.1 | Layar login/register memakai warna Figma (ungu, biru, putih) yang berbeda dari `AppTheme` navy-emas. Aplikasi terlihat seperti dua produk. | K | Semua layar auth ditulis ulang di atas `AuthShell` dan tema yang sama. Tidak ada `Color(0x...)` di luar `app_colors.dart`. |
| 1.2 | Gambar latar auth memakai `Image.network` ke URL Figma bertoken kedaluwarsa (30 hari). Gambar akan rusak, dan layar tidak bisa dipakai offline. | K | Dihapus. Desain memakai warna dan ikon dari tema. |
| 1.3 | Posisi absolut (`top: 267`, `bottom: 370`) membuat elemen menumpuk atau terpotong di layar kecil. | T | Diganti `ListView` + `ConstrainedBox(maxWidth: 480)`. |
| 1.4 | Jarak acak (6, 10, 14, 18, 20, 28). | S | Skala 4 px di `AppSpace` (4, 8, 12, 16, 24, 32, 48) dan `AppRadius` (8, 14, 20). |
| 1.5 | Ukuran font acak. | S | Skala tunggal di `AppText`: 40 / 24 / 18 / 16 / 14 / 13. |
| 1.6 | Emoji sebagai ikon bukti tampil berbeda di tiap perangkat. | S | Ikon Material per jenis bukti (`kindIcon`). |
| 1.7 | Gaya input, tombol, chip, dialog, dan snackbar tersebar per layar. | S | Semua didefinisikan sekali di `AppTheme`. |

## 2. Visual Hierarchy

| # | Temuan | Tingkat | Perbaikan |
|---|---|---|---|
| 2.1 | Beranda game: logo, judul, tagline, dan kasus bersaing di tingkat yang sama. | S | Satu judul besar (40), satu judul layar (24), kartu kasus, lalu aksi. |
| 2.2 | Tiga tombol di beranda terlihat sama penting. | S | Satu aksi utama (emas, "Main solo"), satu sekunder (bergaris), satu aksi gabung di bagian terpisah. |
| 2.3 | Layar sambutan tidak menjelaskan nilai produk. | S | Tiga poin manfaat, lalu satu CTA utama "Masuk" dan satu sekunder "Buat akun". |

## 3. Accessibility

| # | Temuan | Tingkat | Perbaikan |
|---|---|---|---|
| 3.1 | Teks galat memakai `crimsonRed` (#A94A4A): kontras **3,0:1** di latar utama, **2,5:1** di kartu. Gagal WCAG 4.5:1. | K | Warna baru `errorText` (#E58A8A): **6,7:1** dan **5,5:1**. `crimsonRed` tidak dipakai untuk teks. |
| 3.2 | Hijau `evidenceGreen` (#4D967B) sebagai teks di kartu: **4,0:1**. | T | Teks sukses memakai `successText` (#7FD1B0): **9,4:1**. |
| 3.3 | Batas input `border` (#304156) hanya **1,6:1**. Kotak input nyaris tak terlihat (syarat komponen UI 3:1). | T | `borderStrong` (#6F86A4): **4,5:1** di latar, **4,1:1** di panel. |
| 3.4 | Input hanya punya hint, tanpa label. Hint hilang saat mengetik. | T | Semua field memakai label tetap (`CustomTextField`). |
| 3.5 | Warna jadi satu-satunya penanda status (hasil menang atau kalah). | S | Ikon dan teks ikut berubah ("Kasus ditutup" / "Kasus dibuka kembali"). Pilihan memakai ikon radio, bukan hanya warna. |
| 3.6 | Tombol ikon tanpa label. | S | Tooltip pada kirim, keluar, dan tampilkan kata sandi. |
| 3.7 | Fokus terlihat: field berbingkai emas 2 px. Target sentuh: tombol 52 px, field 56 px, chip dan daftar 48 px. | Lulus | Dipertahankan lewat tema. |
| 3.8 | Kontras utama: teks putih di panel 11,5:1, emas di latar 8,2:1, abu `muted` di latar 6,4:1 dan di kartu 5,2:1. | Lulus | Tidak ada perubahan. |

## 4. Forms

| # | Temuan | Tingkat | Perbaikan |
|---|---|---|---|
| 4.1 | Tombol "Sign in" hanya `print('Pressed')`. Tombol "Next" dan "Verif email" langsung pindah layar tanpa validasi apa pun. | K | Validasi nyata: format email, kata sandi 8+ karakter, konfirmasi cocok, email unik, kode 6 digit, kredensial cocok. |
| 4.2 | Galat tidak muncul di dekat field. | T | Pesan galat per field dengan teks yang menjelaskan cara memperbaiki. |
| 4.3 | Tombol Google, Facebook, Github tidak terhubung ke apa pun. | T | Dihapus. Kontrol yang tidak berfungsi lebih merugikan daripada tidak ada. |
| 4.4 | Kata sandi tidak bisa dilihat. | S | Tombol tampilkan/sembunyikan, ditambah `autofillHints` dan `textInputAction` agar tombol Enter pada keyboard bekerja. |
| 4.5 | Teks verifikasi hardcode "Ismail@gmail.com". | T | Memakai email yang didaftarkan. |
| 4.6 | Input kode tidak dibatasi. | R | Hanya angka, maksimal 6, keyboard numerik. |

## 5. Navigation dan Usability

| # | Temuan | Tingkat | Perbaikan |
|---|---|---|---|
| 5.1 | Alur login/register tidak tersambung ke game. | K | Login, verifikasi, lalu `/Home`, dengan riwayat navigasi dibersihkan agar tombol kembali tidak membawa ke form. Ada tombol keluar di beranda. |
| 5.2 | Kesimpulan akhir dikirim tanpa konfirmasi, padahal tidak bisa diulang. | T | Dialog konfirmasi (pola pencegahan galat). |
| 5.3 | Tombol kembali di tengah kasus langsung membuang progres. | T | `PopScope` dengan dialog "Tinggalkan kasus?". |
| 5.4 | Aksi sukses (kode terbuka, saksi ditanyai, hubungan ditemukan) tidak memberi umpan balik. | S | Snackbar dengan ikon dan teks. |
| 5.5 | Tombol "Hubungkan" tampak aktif padahal belum dua bukti dipilih. | S | Nonaktif sampai dua bukti dipilih. |
| 5.6 | Dari hasil tidak ada jalan ke beranda. | S | Tombol "Kembali ke beranda". |

## 6. Onboarding

| # | Temuan | Tingkat | Perbaikan |
|---|---|---|---|
| 6.1 | Pemain baru tidak tahu cara bermain. | S | Teks bantuan singkat per tab, dan layar sambutan menjelaskan tiga langkah inti. Tutorial interaktif belum ada (lihat tindak lanjut). |

## Belum selesai atau perlu tindak lanjut

1. **Akun hanya di memori.** Data hilang saat aplikasi ditutup dan tidak ada email nyata. Kode verifikasi ditampilkan di layar sebagai mode demo. Ganti isi `services/auth_service.dart` dengan Firebase Auth atau API Anda; layar tidak perlu diubah.
2. **Multiplayer masih simulasi bot.**
3. **Hanya tema gelap.** Tema terang belum ada.
4. **Emoji di `case_data.dart`** (field `icon`) sudah tidak dipakai dan boleh dihapus.
5. **Uji manual yang belum dilakukan:** pembaca layar (TalkBack/VoiceOver), font sistem 200%, layar 320 px, dan rotasi.
6. **Satu kasus saja**, tanpa tutorial interaktif.