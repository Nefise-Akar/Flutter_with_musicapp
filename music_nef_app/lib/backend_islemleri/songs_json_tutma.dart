class Music_json
{
  final String music_adi;
  final String sanatci_adi;
  final String kapak_resmi_url;
  final String calinacak_url;
  Music_json({
    required this.music_adi,
    required this.sanatci_adi,
    required this.kapak_resmi_url,
    required this.calinacak_url
  }) ;
  factory Music_json.fromJson(Map<String , dynamic> json)
  {
    return Music_json(music_adi: json['trackName'] ?? 'bilinmeyen şarkı', 
    sanatci_adi: json['artistName'] ?? 'bilinmeyen sanatçı', 
    kapak_resmi_url: json['artworkUrl100'] ?? '',
     calinacak_url: json['previewUrl'] ?? '');
  }
}