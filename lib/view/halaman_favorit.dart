import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../model/restoran_favorit.dart';
import 'halaman_detail_restoran.dart';

class HalamanFavorit extends StatelessWidget {
  const HalamanFavorit({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Restoran Favorit'),
        backgroundColor: Colors.orange,
      ),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<RestoranFavorit>('restoran_favorit').listenable(),
        builder: (context, Box<RestoranFavorit> box, _) {
          if (box.isEmpty) {
            return const Center(child: Text('Belum ada favorit'));
          }

          // PERBAIKAN: Konversi values ke List agar indeks stabil & tidak error saat dihapus
          final daftarFavorit = box.values.toList().cast<RestoranFavorit>();

          return ListView.builder(
            itemCount: daftarFavorit.length,
            itemBuilder: (context, index) {
              final restoran = daftarFavorit[index];
              
              return Dismissible(
                key: Key(restoran.id), // Menggunakan ID unik restoran sebagai Key
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (direction) {
                  // Hapus data dari Hive
                  restoran.delete();
                  
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Dihapus dari favorit'), 
                        backgroundColor: Colors.red,
                        duration: Duration(milliseconds: 1000),
                      )
                  );
                },
                child: Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: Image.network(
                      'https://restaurant-api.dicoding.dev/images/medium/${restoran.idGambar}',
                      width: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (ctx, error, stackTrace) => const Icon(Icons.broken_image, size: 80, color: Colors.grey),
                    ),
                    title: Text(restoran.nama),
                    subtitle: Row(
                      children: [
                        const Icon(Icons.location_on, size: 14, color: Colors.grey),
                        Text(' ${restoran.kota}  '),
                        const Icon(Icons.star, size: 14, color: Colors.orange),
                        Text(' ${restoran.rating}'),
                      ],
                    ),
                    // Tambahkan fungsi hapus juga pada tombol tong sampah
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        restoran.delete();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Dihapus dari favorit'), backgroundColor: Colors.red)
                        );
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HalamanDetailRestoran(idRestoran: restoran.id),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}