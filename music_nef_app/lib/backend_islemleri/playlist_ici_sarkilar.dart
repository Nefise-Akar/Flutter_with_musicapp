class PlaylistSong {
  final String url;
  final String sarki;
  final String sanatci;

  PlaylistSong({
    required this.url,
    required this.sarki,
    required this.sanatci,
  });

  factory PlaylistSong.fromMap(Map<String, dynamic> map) {
    return PlaylistSong(
      url: map['url'],
      sarki: map['sarki'],
      sanatci: map['sanatci'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'url': url,
      'sarki': sarki,
      'sanatci': sanatci,
    };
  }
}
