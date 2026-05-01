import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:music_nef_app/audio_manager.dart';
import 'search_music.dart';
import 'package:music_nef_app/ekran/music_gostergesi.dart';
import 'package:music_nef_app/ekran/search_music.dart';
import 'package:music_nef_app/ekran/music_chatbot.dart';
import 'package:music_nef_app/ekran/playlist_olusturma.dart';
import 'package:music_nef_app/ekran/playlistleri_gosterme.dart';
import 'package:music_nef_app/ekran/profil_sayfası.dart';
void main(List<String> args) {
  runApp(Homepage());
}
class Homepage extends StatefulWidget
{  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
 int secilen_index=2;
 final List<Widget> secilen_sayfa=[
  SearchMusic(),
  MusicChatbot(),
  PlaylistListPage(),
  CreatePlaylistView(),
  ProfilePage()
///
 ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage('assets/mobil_arka_plan.jpg'),
              fit: BoxFit.cover//diğer türlü bütün ekranı kaplamıyordu)
            ),
          )
          ),
          SafeArea(child: secilen_sayfa[secilen_index]), //boşluk eklemek için
          if(AudioManager().sarki_tiklandi==true)
          Positioned(left:0, right:0, bottom:0, child: MusicGostergesi()),
        ]
      ),
      bottomNavigationBar: BottomNavigationBar(currentIndex: secilen_index,
      backgroundColor: Colors.indigoAccent,
      onTap: (index)
      {
        setState(() {
          secilen_index=index;
        });
      },
      type: BottomNavigationBarType.fixed,
      items: [
        const BottomNavigationBarItem(icon: Icon(Icons.search),label: "Arama"),
        BottomNavigationBarItem(icon: Icon(Icons.message),label: "chat"),
        BottomNavigationBarItem(icon:Icon(Icons.home),label: "home"),
        BottomNavigationBarItem(icon: Icon(Icons.playlist_add),label: "oluştur"),
        BottomNavigationBarItem(icon: Icon(Icons.person),label: "profil"),
      ],),
    );
  }
}