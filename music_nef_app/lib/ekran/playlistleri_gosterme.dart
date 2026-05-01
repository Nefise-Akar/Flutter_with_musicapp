import 'package:flutter/material.dart';
import 'package:music_nef_app/backend_islemleri/firestore_service.dart';
import 'package:music_nef_app/backend_islemleri/calma_listesi_veriler.dart';
import 'dart:io';
import 'package:music_nef_app/ekran/playlist_ici.dart';
class PlaylistListPage extends StatelessWidget {
  final PlaylistService service = PlaylistService();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: service.getUserPlaylists(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
        return Center(child: Text("Hata: ${snapshot.error.toString()}"));
          } 

        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final playlists = snapshot.data!;

        if (playlists.isEmpty) {
          return const Center(child: Text("Henüz playlist yok"));
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,//2 sütun
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
              childAspectRatio: 1 //kare olsun dedim daha düzgün çünkü
          ),
          itemCount: playlists.length,
          itemBuilder: (context, index) {
            final playlist = playlists[index]; //benim o anki playlist listemmmm

            return GestureDetector( //detay için tıklmam lazım ya
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlaylistDetailPage(playlist: playlist),
                  ),
                );
              },
              child:GridTile(
    footer: Container(
      padding: const EdgeInsets.all(8),
      alignment: Alignment.centerLeft,
      child: Text(
        playlist.isim,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontWeight: FontWeight.w600,color: Colors.white,fontSize: 20
        ),
      ),
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 1, // kareeee
        child: Image.file(
          File(playlist.kapak_yolu),
          fit: BoxFit.cover,//taşma diye
        ),
      ),
    ),
              ),
            );
          },
        );
      },
    );
  }
}

