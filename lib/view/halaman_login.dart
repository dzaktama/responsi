import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'halaman_daftar_restoran.dart';
import 'halaman_register.dart';

class HalamanLogin extends StatefulWidget {
  const HalamanLogin({Key? key}) : super(key: key);

  @override
  State<HalamanLogin> createState() => _HalamanLoginState();
}

class _HalamanLoginState extends State<HalamanLogin> {
  final TextEditingController _pengendaliNama = TextEditingController();
  final TextEditingController _pengendaliSandi = TextEditingController();

  void _prosesLogin() async {
    String namaInput = _pengendaliNama.text;
    String sandiInput = _pengendaliSandi.text;

    if (namaInput.isNotEmpty && sandiInput.isNotEmpty) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      
      String? namaTerdaftar = prefs.getString('username_reg');
      String? sandiTerdaftar = prefs.getString('password_reg');

      if (namaTerdaftar != null && sandiTerdaftar != null) {
        if (namaInput == namaTerdaftar && sandiInput == sandiTerdaftar) {
          await prefs.setBool('isLogin', true);
          await prefs.setString('username', namaInput);

          if (!mounted) return;

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HalamanDaftarRestoran()),
          );
        } else {
          _tampilPesan('Username atau Password salah', Colors.red);
        }
      } else {
        _tampilPesan('Belum ada akun terdaftar. Silakan daftar dulu.', Colors.orange);
      }
    } else {
      _tampilPesan('Nama dan Password harus diisi', Colors.red);
    }
  }

  void _tampilPesan(String pesan, Color warna) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(pesan), backgroundColor: warna),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Restoran App')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.restaurant_menu, size: 100, color: Colors.orange),
            const SizedBox(height: 20),
            TextFormField(
              controller: _pengendaliNama,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _pengendaliSandi,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _prosesLogin,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: const Text('Login'),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Belum punya akun? '),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const HalamanRegister()),
                    );
                  },
                  child: const Text(
                    'Daftar disini',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}