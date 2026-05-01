import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_nef_app/backend_islemleri/firestore_service.dart';

class CreatePlaylistView extends StatefulWidget {
  @override
  State<CreatePlaylistView> createState() => _CreatePlaylistViewState();
}

class _CreatePlaylistViewState extends State<CreatePlaylistView> {
  final controller = TextEditingController();
  File? image;
  final service = PlaylistService();

  @override
  Widget build(BuildContext context) {
    return Center(
      child:
    Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () async {
              final picked = await ImagePicker().pickImage(
                source: ImageSource.gallery,
              );
              if (picked != null) {
                setState(() => image = File(picked.path));
              }
            },
            child: Container(
              height: 150,
              width: 150,
              color: Colors.grey[300],
              child: image == null
                  ? const Icon(Icons.add_a_photo)
                  : Image.file(image!, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: controller,
            decoration: const InputDecoration(labelText: "Playlist adı"),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () async {
              if (image == null || controller.text.isEmpty) return;

              await service.createPlaylist(
                isim: controller.text,
                kapak_yolu: image!.path,
              );

              controller.clear();
              setState(() => image = null);
            },
            child: const Text("Oluştur"),
          )
        ],
      ),
    ),
    );
  }
}

