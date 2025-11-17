import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/auth.dart';
import 'firebase_options.dart';
import 'screens/vocesabia.dart';
import 'screens/home.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

const apiKey = 'AIzaSyDkkso_36QxSOQcKU3MA8dCWiZ-FQ3lueE';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform
  );

  Gemini.init(apiKey: apiKey, enableDebugging: true);

  Gemini.instance.prompt(parts: [
    Part.text('Write a story about a magic backpack'),
  ]).then((value) {
    print('Resposta: ${value?.output}');
  }).catchError((e) => print('Erro no Gemini: $e'));

  final CollectionReference _contatos =
  FirebaseFirestore.instance.collection('contatos');
  // _contatos.add({"nome" : "Maria", "idade" : "23"});
  _contatos.doc("WtghWgkTeR0Xfd5wYb2T").update({"idade" : "25", "fone" : "76767"});
  QuerySnapshot snapshot = await _contatos.get();
  snapshot.docs.forEach((doc) {
    print(doc.data().toString());
  });

  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: AuthScreen(),
    );
  }
}
