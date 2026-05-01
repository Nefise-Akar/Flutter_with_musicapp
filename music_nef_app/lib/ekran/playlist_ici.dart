import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:music_nef_app/backend_islemleri/firestore_service.dart';
import 'package:music_nef_app/backend_islemleri/calma_listesi_veriler.dart';
import 'package:music_nef_app/audio_manager.dart';
import 'package:music_nef_app/ekran/calma_listesi_muzik_arama.dart';
import 'package:music_nef_app/backend_islemleri/playlist_ici_sarkilar.dart';
class PlaylistDetailPage extends StatelessWidget {
  final PlaylistModel playlist;

  const PlaylistDetailPage({
    Key? key,
    required this.playlist,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(playlist.isim)),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection("playlists")
            .doc(playlist.id)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.data() as Map<String, dynamic>;
          final List sarkilar = data["sarkilar"] ?? [];

          if (sarkilar.isEmpty) {
            return const Center(
              child: Text("Bu playlistte henüz şarkı yok"),
            );
          }

          return ListView.builder(
            itemCount: sarkilar.length,
            itemBuilder: (context, index) {
              final song = PlaylistSong.fromMap(sarkilar[index]);

              return ListTile(
                leading: const Icon(Icons.music_note),
                title: Text(song.sarki),
                subtitle: Text(song.sanatci),
                onTap: () {
                  AudioManager().play(
                    song.url,
                    sarki: song.sarki,
                    sanatci: song.sanatci,
                  );
                },
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PlaylistSearchMusicPage(
                playlistId: playlist.id,
              ),
            ),
          );
        },
      ),
    );
  }
}
