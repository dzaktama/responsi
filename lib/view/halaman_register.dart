import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HalamanRegister extends StatefulWidget {
  const HalamanRegister({Key? key}) : super(key: key);

  @override
  State<HalamanRegister> createState() => _HalamanRegisterState();
}

class _HalamanRegisterState extends State<HalamanRegister> {
  final TextEditingController _pengendaliNama = TextEditingController();
  final TextEditingController _pengendaliSandi = TextEditingController();

  void _prosesRegistrasi() async {
    String nama = _pengendaliNama.text;
    String sandi = _pengendaliSandi.text;

    if (nama.isNotEmpty && sandi.isNotEmpty) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('username_reg', nama);
      await prefs.setString('password_reg', sandi);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Registrasi berhasil! Silakan login.'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nama dan Password tidak boleh kosong'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Akun Baru')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person_add, size: 100, color: Colors.orange),
            const SizedBox(height: 20),
            TextFormField(
              controller: _pengendaliNama,
              decoration: const InputDecoration(
                labelText: 'Buat Username',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _pengendaliSandi,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Buat Password',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _prosesRegistrasi,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: const Text('Daftar Sekarang'),
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Sudah punya akun? Kembali ke Login'),
            ),
          ],
        ),
      ),
    );
  }
}