# Open Drive 3D — Proyek Starter Android

Game mengemudi 3D offline dengan satu mobil, lingkungan kota sederhana, kamera mengikuti mobil, kontrol keyboard dan tombol sentuh.

## Yang dibutuhkan
- Godot Engine 4.3 atau lebih baru.
- Android SDK dan OpenJDK 17 untuk ekspor APK.
- Komputer untuk membangun APK (proyek ini belum berupa APK jadi).

## Menjalankan di komputer
1. Ekstrak folder proyek.
2. Buka Godot.
3. Pilih **Import** lalu pilih `project.godot`.
4. Tekan **F6/F5** untuk menjalankan.

Kontrol:
- W / panah atas: gas
- S / panah bawah: rem atau mundur
- A / panah kiri: belok kiri
- D / panah kanan: belok kanan
- Di Android: gunakan tombol layar.

## Membangun APK Android
1. Instal Godot 4.x.
2. Di Godot, buka **Editor > Manage Export Templates** dan pasang template untuk versi Godot yang digunakan.
3. Instal Android Studio / Android SDK dan OpenJDK 17.
4. Di **Editor Settings > Export > Android**, isi lokasi Android SDK, Java SDK, adb, dan debug keystore sesuai panduan Godot.
5. Buka **Project > Export**, tambahkan preset **Android**.
6. Atur package name, misalnya `com.pixxyz.opendrive3d`.
7. Pilih **Export Project**, lalu simpan sebagai `OpenDrive3D.apk`.
8. Pindahkan APK ke ponsel Android dan instal. Untuk distribusi, buat build release dan tandatangani dengan keystore milik sendiri.

## Catatan
- Seluruh gameplay dan lingkungan dibuat secara lokal; tidak membutuhkan koneksi internet.
- Ini adalah starter project/prototipe. Model mobil, tekstur, suara mesin, lalu lintas AI, misi, dan optimasi perangkat kelas bawah belum ditambahkan.
- Tampilan realistis masih berupa fondasi 3D sederhana; untuk hasil lebih realistis, tambahkan model PBR, HDRI, tekstur jalan, pepohonan, dan pencahayaan yang lebih detail.
- Jika tombol sentuh perlu dipindah atau ukurannya diubah, edit fungsi `_add_touch_button()` di `scripts/main.gd`.
