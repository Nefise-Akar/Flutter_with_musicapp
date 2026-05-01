import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart'as http;
import 'package:music_nef_app/backend_islemleri/songs_json_tutma.dart';
import 'package:just_audio/just_audio.dart';
import 'package:music_nef_app/audio_manager.dart';
import 'package:music_nef_app/ekran/music_chatbot.dart';
class SearchMusic extends StatefulWidget
{
  @override
  State<SearchMusic> createState() => _SearchMusicState();
}

class _SearchMusicState extends State<SearchMusic> {
  final TextEditingController arama_controller=TextEditingController();
  List<Music_json> _arama_sonuclari=[];
  bool _islooding=false;
  Future<void> _muzik_arama(String term) async
  {
    print("çalıştı");
    if(term.isEmpty)
    {
      setState(() {
        _arama_sonuclari=[];
      });
      return;
    }
    //if bitti nef
    setState(() {
      _islooding=true;
      _arama_sonuclari=[];
    });
    //API İSTEK GÖNDERİYORUM
    try {
      final encodeterm=Uri.encodeComponent(term);//türkçe karakter varsa diye
      final url= 'https://itunes.apple.com/search?term=$encodeterm&entity=song&limit=25&country=us';//ben api dan nasıl bir bilgi istiyorum onu düzenledim.
      //istek gönderiyorum
      final response= await http.get(Uri.parse(url)); //sadece url çağırırsam get veri gönderirsem post await yazmamaın sebebi internet bağlantısı
      print(response);
      if(response.statusCode==200)
      {
        final data=json.decode(response.body);
        final List sarki_listesi=data['results'] ?? [];
        setState(() {
          _arama_sonuclari=sarki_listesi
          .map((json)=>Music_json.fromJson(json))
          .where((track)=>track.calinacak_url.isNotEmpty).toList();
        });
      }
      else {
      // HTTP hatası (örneğin 404, 500)
      print('API isteği başarısız: ${response.statusCode}');
    }
  }
  catch (e)
   {
    print("hata oluştu $e");
   }
  finally
   {
    setState(() {
      _islooding=false;
    });
   }
  }
  @override
  Widget build(BuildContext context) {
   return Stack(
    children: [
      Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('assets/music_app_search.jpg',),fit: BoxFit.cover)
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(" Şarkı ara",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white
            ),),
            const SizedBox(height: 16,),
            TextField(
              controller: arama_controller,
              onSubmitted: (value) 
              {
                _muzik_arama(value);
              },
              decoration: InputDecoration(
                hintText: "şarkı adı",
                hintStyle: TextStyle(
                  color: Colors.white70,),
                  prefixIcon: Icon(Icons.search,color:Colors.blue),
                  filled:true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)
                  )
              ),
            ),
           const SizedBox(height: 16),
          Expanded( //Liste kalan tüm alanı kaplasın diye
            child: _islooding
                ? Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  )
                : ListView.builder(
                    itemCount: _arama_sonuclari.length,
                    itemBuilder: (context, index) {
                      final  music = _arama_sonuclari[index];

                      return Card(
                          color: Colors.grey,
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        child: ListTile(
                          onTap: () 
                          { 
                            print("nef 1 2 deneme${music.music_adi}");
                            AudioManager().play(music.calinacak_url,sarki:music.music_adi,sanatci:music.sanatci_adi);
                            //audomanager singleton
                           // AudioManager().sarki_tiklandi=true;//audiomanagerda zaten true gerek yok
                            setState(() {
                              
                            });
                          },
                          title: Text(
                            music.music_adi,
                            style: TextStyle(color: Colors.deepPurple),
                          ),
                          subtitle: Text(
                            music.sanatci_adi,
                            style: TextStyle(color: Colors.purple),
                          ),
                        ),
                      );
                    },
                  ),
          ),
          ],
        ),
      )
    ],
   );
  }
}