import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      backgroundColor:Colors.white38,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 60),

            // Profil foto
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                "https://pixabay.com/tr/users/wingtilldie-3058071/",
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              "Hoş geldin",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              user?.email ?? "E-posta bulunamadı",
              style: TextStyle(color: Colors.white70),
            ),

            const SizedBox(height: 30),

            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.white),
              title: const Text("Favoriler", style: TextStyle(color: Colors.white)),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.settings, color: Colors.white),
              title: const Text("Ayarlar", style: TextStyle(color: Colors.white)),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Çıkış Yap", style: TextStyle(color: Colors.red)),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
