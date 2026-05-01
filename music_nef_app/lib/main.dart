//import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
//import 'package:music_nef_app/create_account.dart';
import 'package:music_nef_app/firebase_options.dart';
import 'package:music_nef_app/giris/log_in.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  //runApp(DevicePreview(builder:(context)=>Myappmusic()));//ARAŞTIR BİR  WİDGET
  runApp(Myappmusic());
}
class Myappmusic extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    return MaterialApp( 
      debugShowCheckedModeBanner: false,
      home: log_in(),
    );
    
  }

}


