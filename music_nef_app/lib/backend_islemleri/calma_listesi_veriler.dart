class PlaylistModel {
  final String id;
  final String isim;
  final String kapak_yolu;
  final List<dynamic> sarkilar;
  final String kullanici_id;

  PlaylistModel({
    required this.id,
    required this.isim,
    required this.kapak_yolu,
    required this.sarkilar,
    required this.kullanici_id,
  });

  factory PlaylistModel.fromFirestore(
    String id,
    Map<String, dynamic> map,
  ) {
    return PlaylistModel(
      id: id,
      isim: map['isim'] ?? 'İsimsiz',
      kapak_yolu: map['kapak_yolu'] ?? '',
      sarkilar: map['sarkilar'] is List ? map['sarkilar'] : [],
      kullanici_id: map['kullanici_id'] ?? '',
    );
  }
}
