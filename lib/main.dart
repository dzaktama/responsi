import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'model/restoran_favorit.dart';
import 'view/halaman_daftar_restoran.dart';
import 'view/halaman_login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Hive.initFlutter();
  Hive.registerAdapter(RestoranFavoritAdapter());
  await Hive.openBox<RestoranFavorit>('restoran_favorit');

  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool isLogin = prefs.getBool('isLogin') ?? false;

  runApp(AplikasiRestoran(isLogin: isLogin));
}

class AplikasiRestoran extends StatelessWidget {
  final bool isLogin;

  const AplikasiRestoran({Key? key, required this.isLogin}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Responsi Mobile',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: isLogin ? const HalamanDaftarRestoran() : const HalamanLogin(),
    );
  }
}