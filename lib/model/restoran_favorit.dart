import 'package:hive/hive.dart';

part 'restoran_favorit.g.dart';

@HiveType(typeId: 0)
class RestoranFavorit extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String nama;

  @HiveField(2)
  final String kota;

  @HiveField(3)
  final double rating;

  @HiveField(4)
  final String idGambar;

  RestoranFavorit({
    required this.id,
    required this.nama,
    required this.kota,
    required this.rating,
    required this.idGambar,
  });
}