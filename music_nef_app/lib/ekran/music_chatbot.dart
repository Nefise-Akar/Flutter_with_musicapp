import 'package:flutter/material.dart';
import 'package:music_nef_app/audio_manager.dart';
class MusicChatbot extends StatefulWidget {
  @override
  State<MusicChatbot> createState() => _MusicChatbotState();
}

class _MusicChatbotState extends State<MusicChatbot> {
  final audio = AudioManager();

  @override
  Widget build(BuildContext context) {
    final ekranYuksekligi = MediaQuery.of(context).size.height;
    final ekrangenisligi = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: Container(
                width: ekrangenisligi,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  image: DecorationImage(image:AssetImage("assets/mesaj.jpeg"),
                  fit: BoxFit.cover ),
                  border: Border.all(
                    color: Colors.red,
                    width: 2,
                  ),
                  color: Colors.blueGrey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: audio.chatbotMesaji.isEmpty
                    ? const Center(
                        child: Text(
                          "şarkı dinlediğindeburadayım",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.pink,
                            fontSize: 16,
                          ),
                        ),
                      )
                    : Text(
                        audio.chatbotMesaji,
                        style: const TextStyle(
                          color: Colors.pink,
                          fontSize: 15,
                        ),
                      ),
              ),
            ),
          );
        },
      ),
    );
  }
}
