import "package:firebase_auth/firebase_auth.dart";
import 'package:flutter/material.dart';
import 'package:projeto2/menu.dart';
import 'home.dart';
import 'login_or_register.dart';

class AuthScreen extends StatefulWidget{
  AuthScreen({super.key});
  @override
  State<AuthScreen> createState(){
    return AuthScreenState();
  }
}

class AuthScreenState extends State<AuthScreen>{
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: _auth.authStateChanges(), //autenticação do Firebase
        builder: (context,  snapshot){
          if (snapshot.hasData){
            return MenuOptions();
          }else{
            return LoginOrRegisterScreen();
          }
        },
      ),
    );
  }
}