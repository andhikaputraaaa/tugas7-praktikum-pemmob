# Tugas 7 - Praktikum Pemrograman Mobile

Aplikasi Flutter dengan fitur login, navigasi, dan profil pengguna menggunakan tema hitam putih yang konsisten.

## 📱 Screenshot Aplikasi

<img width="300" alt="image" src="https://github.com/user-attachments/assets/697ed0f2-65e0-484b-a0a9-c2a4711e0dcc" />
<img width="300" alt="image" src="https://github.com/user-attachments/assets/cb2f6183-1a31-47ea-addc-03e272179dae" />
<img width="300" alt="image" src="https://github.com/user-attachments/assets/b8d727fe-e0de-43b2-86ce-ddc82263bc5c" />
<img width="300" alt="image" src="https://github.com/user-attachments/assets/204b30c2-a1cc-4260-a405-3f7070c2d58d" />

## 🎨 Tema Desain

Aplikasi menggunakan tema **Hitam Putih (Black & White)** yang konsisten di semua halaman:
- **Hitam**: Untuk header, container utama, dan button
- **Putih**: Untuk background utama
- **Abu-abu**: Untuk card, input field, dan elemen sekunder

## 🔄 Alur Aplikasi

### Detail Alur:

1. **Aplikasi Dimulai**
   - `main.dart` menjalankan `MyApp`
   - Menampilkan `LoginPage` sebagai halaman awal

2. **Proses Login**
   - User memasukkan username dan password
   - Validasi dilakukan (username: "Andhika", password: "Andhika")
   - Jika berhasil, username disimpan ke SharedPreferences
   - Navigasi ke HomePage

3. **Home Page**
   - Memuat username dari SharedPreferences
   - Menampilkan profil dengan data statis dan username dinamis
   - Drawer menu tersedia untuk navigasi

4. **Navigasi**
   - Side menu dapat dibuka dari hamburger icon
   - User dapat berpindah antara Home dan About page
   - Username tetap tersimpan di semua halaman

## 📄 Penjelasan Kode Per Halaman

### 1. main.dart

**Kode:**
```dart
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Menu',
      home: LoginPage(),
    );
  }
}
```

**Penjelasan:**
- Entry point aplikasi Flutter
- `main()` menjalankan `MyApp` widget
- `MaterialApp` sebagai root widget
- `LoginPage` diset sebagai halaman awal (`home`)

---

### 2. login_page.dart

**Kode 1 - Menyimpan Username:**
```dart
void _saveUsername() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.setString('username', _usernameController.text);
}
```

**Penjelasan:**
- Fungsi async untuk menyimpan data ke local storage
- `SharedPreferences.getInstance()` mengakses storage
- `setString()` menyimpan username dengan key 'username'

**Kode 2 - Validasi Login:**
```dart
onPressed: () {
  if (_usernameController.text == 'Andhika' &&
      _passwordController.text == 'Andhika') {
    _saveUsername();
    _showDialog('Anda Berhasil Login', const HomePage());
  } else {
    _showDialog('Username dan Password Salah', const LoginPage());
  }
}
```

**Penjelasan:**
- Validasi hardcoded untuk username dan password
- Jika benar, simpan username dan navigasi ke HomePage
- Jika salah, tampilkan pesan error dan tetap di LoginPage

**Kode 3 - Custom Input Field:**
```dart
_showInput(namacontroller, placeholder, isPassword) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 10),
    child: TextField(
      controller: namacontroller,
      obscureText: isPassword,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[300],
        // ... styling lainnya
      ),
    ),
  );
}
```

**Penjelasan:**
- Fungsi reusable untuk membuat text field
- Parameter `isPassword` untuk menyembunyikan input password
- Styling konsisten dengan tema hitam putih

---

### 3. home_page.dart

**Kode 1 - Memuat Username:**
```dart
void _loadUsername() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  namauser = prefs.getString('username');
  setState(() {});
}

@override
void initState() {
  super.initState();
  _loadUsername();
}
```

**Penjelasan:**
- `_loadUsername()` mengambil username dari SharedPreferences
- Dipanggil di `initState()` saat widget pertama kali dibuat
- `setState()` memicu rebuild widget untuk menampilkan username

**Kode 2 - Profile Card Builder:**
```dart
Widget _buildProfileCard(IconData icon, String label, String value) {
  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.grey[300],
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: Colors.white, size: 24),
        ),
        // ... text widgets
      ],
    ),
  );
}
```

**Penjelasan:**
- Fungsi reusable untuk membuat card profil
- Menerima icon, label, dan value sebagai parameter
- Konsisten dalam styling untuk semua card

**Kode 3 - Penggunaan Data:**
```dart
_buildProfileCard(
  Icons.person_outline,
  'Username',
  namauser ?? 'User',  // Dinamis dari login
),
_buildProfileCard(
  Icons.work_outline,
  'Profesi',
  'Mobile Developer',  // Statis
),
```

**Penjelasan:**
- Username menggunakan data dari SharedPreferences (dinamis)
- Data lain seperti profesi, email, dll adalah statis
- Operator `??` untuk fallback value jika namauser null

---

### 4. about_page.dart

**Kode - About Card Builder:**
```dart
Widget _buildAboutCard(IconData icon, String title, String description) {
  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.grey[300],
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 12),
            Text(title, /* ... styling */),
          ],
        ),
        const SizedBox(height: 12),
        Text(description, /* ... styling */),
      ],
    ),
  );
}
```

**Penjelasan:**
- Fungsi untuk membuat card informasi about
- Layout berbeda dengan home (vertikal vs horizontal)
- Menerima title dan description yang lebih panjang
- Semua data bersifat statis

**Penggunaan:**
```dart
_buildAboutCard(
  Icons.person,
  'Biography',
  'Saya adalah seorang Mobile Developer enthusiast...',
),
```

---

### 5. sidemenu.dart

**Kode - Drawer Navigation:**
```dart
return Drawer(
  backgroundColor: Colors.white,
  child: ListView(
    children: [
      DrawerHeader(
        decoration: const BoxDecoration(color: Colors.black),
        child: Column(/* ... header content */),
      ),
      ListTile(
        leading: Container(/* ... icon container */),
        title: const Text('Home'),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const HomePage()),
          );
        },
      ),
      // ... menu lainnya
    ],
  ),
);
```

**Penjelasan:**
- `Drawer` widget untuk side menu
- `ListView` berisi menu items
- `DrawerHeader` untuk bagian atas drawer dengan styling hitam
- `ListTile` untuk setiap menu item
- `Navigator.push()` untuk navigasi ke halaman lain

**Kode - Menu Navigation:**
```dart
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => const HomePage()),
  );
}
```

**Penjelasan:**
- Menggunakan `Navigator.push()` untuk navigasi
- `MaterialPageRoute` membuat route baru
- Widget target halaman di-pass melalui builder

---
