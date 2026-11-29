## Catatan dari refleksi VibeCode

### back-button-conditional

Screens in this app are sometimes reachable two ways: as a tab inside a shell (not pushed, so the Navigator stack is empty) and as a route pushed from another screen. A back arrow is therefore gated on `Navigator.of(context).canPop()` and handed to the shared `CakuAppBar` as `showBack`, so the tab variant never renders a back button with nothing to pop. `showBack` already pops via `maybePop()` and carries the "Kembali" tooltip, so no separate back widget is needed.

<!-- ditambahkan 2026-11-29T00:36:11.226Z -->

### format-selektif

Direktori `lib` tidak seragam rapi menurut `dart format`, sehingga menjalankan formatter untuk seluruh direktori mengubah banyak file yang tidak ada kaitannya dengan perubahan yang sedang dikerjakan dan menghasilkan diff besar yang harus dikembalikan. Perapian format dilakukan pada file yang memang sedang diubah saja.

<!-- ditambahkan 2026-11-29T07:46:32.436Z -->

### tombol-pojok-appbar

Tombol navigasi di pojok atas layar — kiri (kembali) maupun kanan (profil, keranjang) — memakai satu gaya bersama: lingkaran putih penuh, bingkai 1.0, diameter 44px, ikon 21px. Ukuran dan bingkai itu disamakan dengan tombol aksi di header beranda, yang menjadi acuan tampilan aplikasi ini. Dua tombol yang berdampingan dipisahkan jarak kecil standar ditambah padding kanan 4px agar tidak menempel.

Tiga bentuk pemakaiannya: `CakuAppBarAction` untuk `leading` dan `actions` milik `CakuAppBar` (termasuk tombol kembali bawaan saat `showBack` aktif), `appBarCircleButtonStyle` untuk `IconButton` yang perlu badge (misalnya keranjang), dan `CakuCircleButton` untuk tombol bergaya sama di luar app bar seperti yang ditumpuk di atas foto header.

Pengecualian yang disengaja: layar Masuk/Daftar memakai tautan teks "Kembali" di dalam alur konten, bukan ikon di pojok, jadi tidak diberi bingkai bulat.

<!-- ditambahkan 2026-11-29T10:42:31.694Z -->
