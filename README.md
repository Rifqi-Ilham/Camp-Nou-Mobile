# Tugas 7: Elemen Dasar Flutter
Nama: Muhammad Rifqi Ilham  
Kelas: PBP-E  
NPM: 2406495483

##  Jelaskan apa itu widget tree pada Flutter dan bagaimana hubungan parent-child (induk-anak) bekerja antar widget.
Widget tree adalah struktur hirearki yang menggambarkan bagaimana setiap widget terhubung. Hubungan antar-widget akan membentuk hubungan parent-child. Pada hubungan ini, Parent widget adalah widget yang membungkus atau mengandung widget lain, sedangkan child widget adalah widget yang terletak pada widget parent, dan akan menyesuaikan tampilannya berdasarkan properti atau konteks yang diberikan oleh parent.

## Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya.
Widget yang digunakan pada projek ini:
1. MaterialApp = root aplikasi yang mengatur tema global aplikasi
2. Scaffold = membentuk struktur halamman
3. Appbar = menampilkan page judul
4. Column = menyusun widget secara vertikal
5. Row = menyusun widget secara horizontal
6. Card = menampilkan informasi di kotak, (i.e NPM, nama, kelas)
7. Griedview.count = menampilkan tombol menu
8. Text = menampilkan text
9. Icon = menampilkan icon
10. Inkwell = menangan aksi apabila tombol ditekna
11. Snackbar = menampilkan pesan singkat  

Selain itu, digunakan juga widget pendukung seperti Padding, Container, Center, dan SizedBox untuk mengatur tata letak dan jarak antar elemen.

##  Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini sering digunakan sebagai widget root.
MaterialApp adalah widget inti yang berfungsi sebagai entri poin utama dalam membangun dan mengatur fondasi kerangka aplikasi. Hal ini dilakukan dengan menyediakan pengaturan config global, serta menginisialisasi semua component lain.

## Jelaskan perbedaan antara StatelessWidget dan StatefulWidget. Kapan kamu memilih salah satunya?
Perbedaan pertama adalah data dan properti pada StatelessWidget bersifat immutable, sedangkan pada StatefulWidget mutable (bisa diubah). Lalu, StatelessWidget tidak mengatur internal state, sedangkan StatefulWidget menghandle dynamic content dan user interactions, sehingga pada StatelessWidget, kita harus melakukan rebuild jika ingin melihat perubahaan saat kita mengupdate code, sedangkan pada StatefulWidget kita bisa gunakan setState() untuk memperbarui tampilan, tanpa perlu melakukan rebuild.

## Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di metode build?
BuildContext adalah objek yang merepresentasikan lokasi dari widget pada widget tree. BuildContext membuat refference point untuk masing-masing widget, sehingga tiap widget dapat mengerti posisi mereka dan dapat berinteraksi dengan UI. Penggunaan BuildContext pada metode build dimulai dengan menulusuri tree wiidget untuk mencari dan berinteraksi dengan ancestor widget, melakukan suatu aksi atas nama widget tersebut (ex: showDialog, showModalBottomSheet, etc), lalu memperbarui UI secara efisien dengan identifikasi posisi tiap widget yang sudah dilakukan. 

## Jelaskan konsep "hot reload" di Flutter dan bagaimana bedanya dengan "hot restart".
Konsep Hot Reload bekerja dengan langsung "meng-inject" kode terbaru ke Dart Runtime, lalu setelah Dart Runtime mengupdate class nya dengan versi terbaru, flutter framework akan secara otomatis membangun ulang widget tree, sehingga developer dapat melihat perubahannya. Berbeda dengan hot reload, konsep hot restart benar-benar me-restart aplikasi flutter pada VM dart, proses ini akan menghapus seluruh state dan memulai eksekusi aplikasi dari awal, sehingga membutuhkan waktu yang lebih lama dibandingkan Hot Reload.