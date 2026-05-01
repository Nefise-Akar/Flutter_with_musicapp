import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:music_nef_app/giris/log_in.dart';

class create_hesap extends StatefulWidget
{ 
  @override
  State<create_hesap> createState() => _create_hesapState();
}

class _create_hesapState extends State<create_hesap> {
  var emailcontroller=TextEditingController();
  var passwordcontroller=TextEditingController();

  @override 
  Widget build(BuildContext context) {
   return Scaffold(
    backgroundColor: Colors.transparent,
    body:Stack(
      children: [
        Container(
           decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage('assets/giris_background.jpg'),
              fit:BoxFit.cover,
              )
            ),
        ),
        Center(
          child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children:
         [
          SizedBox(height: MediaQuery.of(context).size.height * 0.3),//ekranda aşağı kaydırdım textfieldları falan
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.8,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
          TextField(
            controller: emailcontroller,
            autofocus: true,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.go,//ya bu klavyede tik search işareti falan varya onu değiştiriyor
            maxLength: 50,
            cursorColor: Colors.amber,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.mail),
              border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
              filled: true,
              fillColor: Colors.blueGrey.shade50,
              hintText: "mail giriniz",
              //labelText: "mail",
            ),
          ),
          SizedBox(height: 10,), //bunu sonra dinamik hale getir
          TextField(
            controller: passwordcontroller,
            autofocus: true,
            keyboardType: TextInputType.visiblePassword,
            textInputAction: TextInputAction.go,//ya bu klavyede tik search işareti falan varya onu değiştiriyor
            maxLength: 50,
            cursorColor: Colors.amber,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.password),
              border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8.0))),
              filled: true,
              fillColor: Colors.blueGrey.shade50,
              hintText: "şifre giriniz",
              labelText: "şifre",
            ),
          ),
          SizedBox(height:10),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async
              {
                String mail=emailcontroller.text.trim();
                String pass=passwordcontroller.text.trim();
                if(pass.length<6)
                {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("Şifre uzunluğu 6`dan küçük olamaz.")));
                }
                if(mail.isEmpty || pass.isEmpty)
                {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("boş alanları doldurunuz.")));
                }
                else
                {
                  try{
                    await FirebaseAuth.instance.createUserWithEmailAndPassword(email: mail, password: pass).then((value){
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("hesap başarıyla oluşturuldu.")));
                     Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>log_in()));
                  });
                  }
                  catch(err)
                  {
                    Text(err.toString());
                  }
                }
              },
              child: Text("Hesap oluştur"),
            ),
          )
              ],
            ),
          )
            ],
          ),
          ),
        )
      ],
    )
   );
  }
}