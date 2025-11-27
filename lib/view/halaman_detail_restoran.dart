import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../controller/sumber_api.dart';
import '../model/restoran_favorit.dart';

class HalamanDetailRestoran extends StatefulWidget {
  final String idRestoran;

  const HalamanDetailRestoran({Key? key, required this.idRestoran}) : super(key: key);

  @override
  State<HalamanDetailRestoran> createState() => _HalamanDetailRestoranState();
}

class _HalamanDetailRestoranState extends State<HalamanDetailRestoran> {
  final SumberApi _sumberApi = SumberApi();
  late Future<Map<String, dynamic>> _futureDetail;
  late Box<RestoranFavorit> _kotakFavorit;
  bool _isFavorit = false;

  @override
  void initState() {
    super.initState();
    _futureDetail = _sumberApi.ambilDetailRestoran(widget.idRestoran);
    _kotakFavorit = Hive.box<RestoranFavorit>('restoran_favorit');
    _cekStatusFavorit();
  }

  void _cekStatusFavorit() {
    setState(() {
      _isFavorit = _kotakFavorit.containsKey(widget.idRestoran);
    });
  }

  void _ubahStatusFavorit(Map<String, dynamic> restoran) {
    if (_isFavorit) {
      _kotakFavorit.delete(widget.idRestoran);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Dihapus dari favorit'), backgroundColor: Colors.red),
      );
    } else {
      final favoritBaru = RestoranFavorit(
        id: restoran['id'],
        nama: restoran['name'],
        kota: restoran['city'],
        rating: (restoran['rating'] as num).toDouble(),
        idGambar: restoran['pictureId'],
      );
      _kotakFavorit.put(widget.idRestoran, favoritBaru);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ditambahkan ke favorit'), backgroundColor: Colors.green),
      );
    }
    _cekStatusFavorit();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<Map<String, dynamic>>(
        future: _futureDetail,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData) {
            return const Center(child: Text('Data tidak ditemukan'));
          }

          var restoran = snapshot.data!;
          var kategori = (restoran['categories'] as List).map((e) => e['name']).join(', ');
          var makanan = (restoran['menus']['foods'] as List);
          var minuman = (restoran['menus']['drinks'] as List);

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                backgroundColor: Colors.orange,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(restoran['name']),
                  background: Hero(
                    tag: restoran['id'],
                    child: Image.network(
                      'https://restaurant-api.dicoding.dev/images/medium/${restoran['pictureId']}',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                actions: [
                  IconButton(
                    icon: Icon(_isFavorit ? Icons.favorite : Icons.favorite_border),
                    color: _isFavorit ? Colors.red : Colors.white,
                    onPressed: () => _ubahStatusFavorit(restoran),
                  )
                ],
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.location_on, color: Colors.grey),
                          Text('${restoran['address']}, ${restoran['city']}'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.orange),
                          Text('${restoran['rating']}'),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text('Kategori:', style: TextStyle(fontWeight: FontWeight.bold)),
                      Chip(label: Text(kategori)),
                      const SizedBox(height: 16),
                      const Text('Deskripsi:', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(restoran['description'], textAlign: TextAlign.justify),
                      const SizedBox(height: 16),
                      const Text('Menu Makanan:', style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(
                        height: 50,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: makanan.length,
                          itemBuilder: (context, index) {
                            return Card(
                              color: Colors.orange[100],
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Center(child: Text(makanan[index]['name'])),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text('Menu Minuman:', style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(
                        height: 50,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: minuman.length,
                          itemBuilder: (context, index) {
                            return Card(
                              color: Colors.blue[100],
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Center(child: Text(minuman[index]['name'])),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text('Review Pelanggan:', style: TextStyle(fontWeight: FontWeight.bold)),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: (restoran['customerReviews'] as List).length,
                        itemBuilder: (context, index) {
                          var review = restoran['customerReviews'][index];
                          return Card(
                            child: ListTile(
                              leading: const CircleAvatar(child: Icon(Icons.person)),
                              title: Text(review['name']),
                              subtitle: Text('${review['review']}\n${review['date']}'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}