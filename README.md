# Tugas 9: Integrasi Layanan Web Django dengan Aplikasi Flutter
Nama: Muhammad Rifqi Ilham  
Kelas: PBP-E  
NPM: 2406495483

## jelaskan mengapa kita perlu membuat model Dart saat mengambil/mengirim data JSON? Apa konsekuensinya jika langsung memetakan Map<String, dynamic> tanpa model (terkait validasi tipe, null-safety, maintainability)?
kita perlu membuat model dart supaya kode kita bisa menjadi lebih aman, robust, dan maintanable. Kode akan lebih secured karena dart yang merupakan bahasa pemrograman yang strict, akan men-compile dan mengecek error yang ada. Selain itu, ia juga membuat kode kita menjadi lebih terstruktur, dan mudah dibaca. Kita juga bisa menggunakan fitur seperti null safety.

##  Apa fungsi package http dan CookieRequest dalam tugas ini? Jelaskan perbedaan peran http vs CookieRequest.
cookieRequest disini berperan sembagai jembatan antara flutter dan django, dimana ia menyimpan session cookie, dan juga mengatur login, logout, dan CSRF token. Perbedaan antara cookieRequest dengan HTTP adalah http biasa tidak menyimpan session atau cookie, sehingga login django tidak akan bertahan, dan setiap request setelah login akan dianggap AnonymousUser. 

##  Jelaskan mengapa instance CookieRequest perlu untuk dibagikan ke semua komponen di aplikasi Flutter.
Karena CookieRequest menyimpan session django dan harus digunakan oleh semua halaman agar status login dipertahankan dan request dikirim oleh user yang sama.

##  Jelaskan konfigurasi konektivitas yang diperlukan agar Flutter dapat berkomunikasi dengan Django. Mengapa kita perlu menambahkan 10.0.2.2 pada ALLOWED_HOSTS, mengaktifkan CORS dan pengaturan SameSite/cookie, dan menambahkan izin akses internet di Android? Apa yang akan terjadi jika konfigurasi tersebut tidak dilakukan dengan benar?
Flutter berkomunikasi dengan django melalui address khusus yakni 10.0.2.2, sehingga address ini harus kita tambahkan di ALLOWED_HOSTS. Namun masalahnya, Django menganggap Flutter web sebagai origin yang berbeda, sehingga perlu kita aktifkan CORS agar flutter bisa mengirim request ke django. Flutter juga perlu untuk bisa mengakses session cookie untuk login, agar tidak terdeteksi sebagai cross-site, kita konfigurasi juga CSRF di settings.py & kita tambahkan izin internet di Flutter agar flutter android bisa mengakses internet.

##  Jelaskan mekanisme pengiriman data mulai dari input hingga dapat ditampilkan pada Flutter.
Pertama, user mengisi form dan mengirim data, disini flutter akan mengambil semua input, membungkus data itu menjadi JSON, lalu mengirim json ke django, django akan menerima POST request berisi JSON dan di decode menjadi dictionary. Setelah itu, Django akan membuat model baru dan mengisi field berdasarkan JSON dari flutter. Apabila sukses, flutter akan mengirim GET request ke django, dan django akan mengembalikan kembali JSON yang berisi data tersebut, lalu dilakukan looping dari setiap object JSON di flutter, mengubahnya menjadi objek Dart, dan disimpan ke list, sehingga data bisa ditampilkan

## Jelaskan mekanisme autentikasi dari login, register, hingga logout. Mulai dari input data akun pada Flutter ke Django hingga selesainya proses autentikasi oleh Django dan tampilnya menu pada Flutter.
Pertama, user mengisi form register dan membuat akun, disini flutter akan menyiapkan form dan mengirim POST request. Django akan menerima request register dan membuat akun baru. Apabila berhasil, Flutter akan menerima JSON yang berisi status yang sukses. Setelah akun berhasil dibuat, user bisa melakukan login dengan memasukan username & password, lalu Flutter akan kembali mengirim POST ke django, disini CookieRequest akan secara otomatis mengaktifkan session management & Cookie Persistence. Django akan memverifikasi username & password, apabila benar, maka Django akan membuat session dan mengirim sessionid cookie ke flutter. Setelah login sukses, akan ditampilkan nama user di UI dan dikirim user_id ke django, sehingga user bisa berhasil masuk ke menu. Mekanisme autentikasi disini memastikan bahwa django tahu user mana yang mengakses sesi tersebut. Lalu untuk logout, user akan memilih logout dan flutter akan memanggil logout, setelah itu Django akan menghapus session, dan mengirim cookie sessionid yang kosong. Setelahnya, flutter akan kembali ke halaman login.

## Jelaskan bagaimana cara kamu mengimplementasikan checklist di atas secara step-by-step! (bukan hanya sekadar mengikuti tutorial).
berikut adalah langkah-langkah saya dalam menyelesaikan checklist:
1. membuat django-app baru bernama authentication, lalu menambahkannya ke settings.py
2. menginstall corsheaders dengan pip, menambahkan ke list requirements, lalu melakukan konfigurasinya di settings.py
3. membuat fungsi login & register di views.py django-app authentication, lalu melakukan routing
4. membuat tampilan login dan register dengan membuat login.dart dan register.dart
5. menginstall package provider dan pbp_django_auth dan memodifikasi main.dart 
6. membuat endpoint khusus untuk flutter dengan fungsi create_flutter, lalu melakukan routing 
7. menambahkan depedensi http, lalu mengizinkan akses internet di androidManifest.xml, serta membuat fungsi proxy_image untuk thumbnail
8. menambahkan tampilan dart untuk product_entry_card.dart, product_entry_list.dart & product_detail.dart









# Tugas 8: Flutter Navigation, Layouts, Forms, and Input Elements
Nama: Muhammad Rifqi Ilham  
Kelas: PBP-E  
NPM: 2406495483

## Jelaskan perbedaan antara Navigator.push() dan Navigator.pushReplacement() pada Flutter. Dalam kasus apa sebaiknya masing-masing digunakan pada aplikasi Football Shop kamu?
Navigator.push() menambahkan suatu route baru ke dalam stack navigasi yang dikelola oleh Navigator. Dengan demikian, halaman baru akan ditampilkan di atas halaman sebelumnya, dan pengguna masih dapat kembali ke halaman sebelumnya menggunakan tombol back. Sementara itu, Navigator.pushReplacement() menghapus route yang sedang aktif dari stack dan menggantinya dengan route baru. Hal ini menyebabkan halaman lama dihapus dari stack, sehingga ketika pengguna menekan tombol back, mereka tidak akan kembali ke halaman sebelumnya.

## Bagaimana kamu memanfaatkan hierarchy widget seperti Scaffold, AppBar, dan Drawer untuk membangun struktur halaman yang konsisten di seluruh aplikasi?
Saya menggunakan Scaffold sebagai kerangka dasar setiap halaman agar memiliki struktur yang konsisten, AppBar untuk menampilkan judul dan warna utama aplikasi, serta Drawer untuk menyediakan navigasi antar halaman utama. Dengan memanfaatkan hierarchy widget, setiap halaman pada aplikasi memiliki tampilan dan navigasi yang konsisten di seluruh aplikasi.

## Dalam konteks desain antarmuka, apa kelebihan menggunakan layout widget seperti Padding, SingleChildScrollView, dan ListView saat menampilkan elemen-elemen form? Berikan contoh penggunaannya dari aplikasi kamu.
Kelebihan dalam menggunakan layout widget seperti Padding, SiingleChildScrollView dan ListView dapat membuat layout aplikasi kita bisa menjadi lebih rapi, responsif dan fleksibel di berbagai ukuran layar. Seperti yang diterapkan di form, Padding digunakan di setiap field input agar ada jarak pada field. Lalu, SingheChildScrollView digunakan agar halaman bisa di scroll jika kontennya tinggi. Sedangkan ListView belum diimplementasikan disini, namun nantinya bisa diimplementasikan dalam penampilan produk. Sehingga, dengan menggunakan layout widget, tampilan form menjadi lebih rapi dan nyaman saat digunakan oleh user.

## Bagaimana kamu menyesuaikan warna tema agar aplikasi Football Shop memiliki identitas visual yang konsisten dengan brand toko?
Dengan menggunakan primary color consisten melalui ThemeData pada MaeterialApp, dan karena saya menggaung tema toko barcelona, saya memilih warna biru gelap seperti pada projek django sebelumnya. Warna ini digunakan secara konsisten di Appbar, ElevatedButton, Drawheader serta Icon dan highlight penting lainnya, sehingga aplikasi secara keseluruhan menjadi lebih senada.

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