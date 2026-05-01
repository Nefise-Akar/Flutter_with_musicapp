import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_nef_app/backend_islemleri/playlist_ici_sarkilar.dart';
import 'package:music_nef_app/backend_islemleri/calma_listesi_veriler.dart';
class PlaylistService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get _userId => _auth.currentUser!.uid;

  Future<void> createPlaylist({
    required String isim,
    required String kapak_yolu,
  }) async {
    await _firestore.collection('playlists').add({
      'isim': isim,
      'kapak_yolu': kapak_yolu,
      'kullanici_id': _userId,
      'sarkilar': [],
      'olusturma_zamani': FieldValue.serverTimestamp(),
    });
  }

  
  Stream<List<PlaylistModel>> getUserPlaylists() {
    return _firestore
        .collection('playlists')
        .where('kullanici_id', isEqualTo: _userId)
        .orderBy('olusturma_zamani', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return PlaylistModel.fromFirestore(doc.id, doc.data());
      }).toList();
    });
  }

  Future<void> addSongToPlaylist({
    required String playlistId,
    required PlaylistSong song,
  }) async {
    await _firestore.collection('playlists').doc(playlistId).update({
      'sarkilar': FieldValue.arrayUnion([song.toMap()]),
    });
  }

  Future<void> removeSongFromPlaylist({
    required String playlistId,
    required PlaylistSong song,
  }) async {
    await _firestore.collection('playlists').doc(playlistId).update({
      'sarkilar': FieldValue.arrayRemove([song.toMap()]),
    });
  }
}