import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../controller/sumber_api.dart';
import 'halaman_detail_restoran.dart';
import 'halaman_favorit.dart';
import 'halaman_login.dart';

class HalamanDaftarRestoran extends StatefulWidget {
  const HalamanDaftarRestoran({Key? key}) : super(key: key);

  @override
  State<HalamanDaftarRestoran> createState() => _HalamanDaftarRestoranState();
}

class _HalamanDaftarRestoranState extends State<HalamanDaftarRestoran> {
  String _namaPengguna = '';
  final SumberApi _sumberApi = SumberApi();
  late Future<List<dynamic>> _futureRestoran;
  String _kategoriFilter = 'Semua';

  @override
  void initState() {
    super.initState();
    _muatNamaPengguna();
    _futureRestoran = _sumberApi.ambilDaftarRestoran();
  }

  void _muatNamaPengguna() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _namaPengguna = prefs.getString('username') ?? 'Pengguna';
    });
  }

  void _logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const HalamanLogin()),
      (route) => false,
    );
  }

  void _filterRestoran(String kueri) {
    setState(() {
      _kategoriFilter = kueri;
      if (kueri == 'Semua') {
        _futureRestoran = _sumberApi.ambilDaftarRestoran();
      } else {
        _futureRestoran = _sumberApi.cariRestoran(kueri);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Halo, $_namaPengguna!', style: const TextStyle(fontSize: 18)),
            const Text('Mau makan apa hari ini?', style: TextStyle(fontSize: 12)),
          ],
        ),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HalamanFavorit()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 60,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(8),
              children: [
                _tombolFilter('Semua'),
                _tombolFilter('Italia'),
                _tombolFilter('Modern'),
                _tombolFilter('Sunda'),
                _tombolFilter('Jawa'),
                _tombolFilter('Bali'),
                _tombolFilter('Sop'),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: _futureRestoran,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Tidak ada data restoran'));
                }

                return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    var restoran = snapshot.data![index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      child: ListTile(
                        leading: Hero(
                          tag: restoran['id'],
                          child: Image.network(
                            'https://restaurant-api.dicoding.dev/images/medium/${restoran['pictureId']}',
                            width: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(restoran['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.location_on, size: 16, color: Colors.grey),
                                Text(restoran['city']),
                              ],
                            ),
                            Row(
                              children: [
                                const Icon(Icons.star, size: 16, color: Colors.orange),
                                Text('${restoran['rating']}'),
                              ],
                            ),
                          ],
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HalamanDetailRestoran(idRestoran: restoran['id']),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _tombolFilter(String label) {
    bool isSelected = _kategoriFilter == label;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        selectedColor: Colors.orange,
        onSelected: (bool selected) {
          _filterRestoran(label);
        },
      ),
    );
  }
}