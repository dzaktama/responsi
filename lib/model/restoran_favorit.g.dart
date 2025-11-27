// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restoran_favorit.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RestoranFavoritAdapter extends TypeAdapter<RestoranFavorit> {
  @override
  final int typeId = 0;

  @override
  RestoranFavorit read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RestoranFavorit(
      id: fields[0] as String,
      nama: fields[1] as String,
      kota: fields[2] as String,
      rating: fields[3] as double,
      idGambar: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, RestoranFavorit obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.nama)
      ..writeByte(2)
      ..write(obj.kota)
      ..writeByte(3)
      ..write(obj.rating)
      ..writeByte(4)
      ..write(obj.idGambar);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RestoranFavoritAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
