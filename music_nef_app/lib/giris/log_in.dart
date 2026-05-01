import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:music_nef_app/giris/create_account.dart';
import 'package:music_nef_app/ekran/homepage.dart';
class log_in extends StatefulWidget
{ 
  @override
  State<log_in> createState() => _login();
}

class _login extends State<log_in> {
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
              onPressed: ()
              {
                String mail=emailcontroller.text.trim();
                String pass=passwordcontroller.text.trim();
                if(mail.isEmpty || pass.isEmpty)
                {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("boş alanları doldurunuz.")));
                }
                else
                {
                  try{
                     FirebaseAuth.instance.signInWithEmailAndPassword(email: mail, password: pass).then((value){
                         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("Giriş başarılı.")));
                         Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Homepage()));
                     });
                  }
                  catch(err){
                     print(err);
                  }
                }
              },
              child: Text("Giriş yap"),
            ),
          ),
          SizedBox(height: 10),
          InkWell
          (onTap: ()
          {
            Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>create_hesap()));
          },
            child: Text("hesabınız yok mu kaydolun",style: TextStyle(color:Colors.black),))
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


