import 'package:flutter/material.dart';
import 'package:music_nef_app/audio_manager.dart';

class MusicGostergesi extends StatelessWidget {
  final audio=AudioManager();
  @override
  Widget build(BuildContext context) {
    return Container(
       height: 60,
       decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color:  Colors.white10,
       ),
       alignment:Alignment.center,
       child: Row(
        children: [
          Expanded(child: Text("     ${audio.sarki_adi} ~ ${audio.sanatci_adi}",selectionColor: Colors.deepOrange,overflow: TextOverflow.ellipsis,style: TextStyle(fontSize: 18),)),
          StreamBuilder<bool>(stream:audio.play_streamim,initialData: false, builder: (context,snapshot)
          {
            final caliyormu=snapshot.data ?? false;
            return IconButton(onPressed:()
            {
              caliyormu ? audio.player.pause() : audio.player.play();
            }, icon: Icon(caliyormu ? Icons.pause : Icons.play_arrow));
          })
          
        ]
       ),
    );
  }
}