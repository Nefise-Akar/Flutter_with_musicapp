import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:music_nef_app/backend_islemleri/songs_json_tutma.dart';
import 'package:music_nef_app/backend_islemleri/firestore_service.dart';
import 'package:music_nef_app/backend_islemleri/playlist_ici_sarkilar.dart';
class PlaylistSearchMusicPage extends StatefulWidget {
  final String playlistId;

  const PlaylistSearchMusicPage({
    Key? key,
    required this.playlistId,
  }) : super(key: key);

  @override
  State<PlaylistSearchMusicPage> createState() =>
      _PlaylistSearchMusicPageState();
}

class _PlaylistSearchMusicPageState extends State<PlaylistSearchMusicPage> {
  final TextEditingController aramaController = TextEditingController();
  final PlaylistService _service = PlaylistService();

  List<Music_json> _sonuclar = [];
  bool _loading = false;

  Future<void> muzikAra(String term) async {
    if (term.isEmpty) return;

    setState(() {
      _loading = true;
      _sonuclar = [];
    });

    final url =
        'https://itunes.apple.com/search?term=${Uri.encodeComponent(term)}&entity=song&limit=25';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List list = data['results'];

      setState(() {
        _sonuclar = list
            .map((e) => Music_json.fromJson(e))
            .where((m) => m.calinacak_url.isNotEmpty)
            .toList();
      });
    }

    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Playlist'e Şarkı Ekle")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: aramaController,
              onSubmitted: muzikAra,
              decoration: const InputDecoration(
                hintText: "Şarkı ara",
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: _sonuclar.length,
                    itemBuilder: (context, index) {
                      final music = _sonuclar[index];

                      return ListTile(
                        title: Text(music.music_adi),
                        subtitle: Text(music.sanatci_adi),
                        trailing: const Icon(Icons.add),
                        onTap: () async {
                          final song = PlaylistSong(
                            url: music.calinacak_url,
                            sarki: music.music_adi,
                            sanatci: music.sanatci_adi,
                          );

                          await _service.addSongToPlaylist(
                            playlistId: widget.playlistId,
                            song: song,
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Şarkı playlist'e eklendi"),
                            ),
                          );
                        },
                      );
                    },
                  ),
          )
        ],
      ),
    );
  }
}