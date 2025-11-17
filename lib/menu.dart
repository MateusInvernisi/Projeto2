import 'package:flutter/material.dart';
import 'package:projeto2/screens/image_labeling.dart';
import 'package:projeto2/screens/translation.dart';
import 'screens/mapa_list.dart';
import 'screens/mapa.dart';
import 'screens/vocesabia.dart';
import 'screens/home.dart';
import 'screens/chat.dart';

class MenuOptions extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return MenuOptionsState();
  }
}

class MenuOptionsState extends State<MenuOptions>{
  int paginaAtual = 0;
  PageController? pc;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( //para o menu aparecer
        title: Text('Menu Principal'),
        backgroundColor: Colors.white70,
      ),
      body: PageView(
        controller: pc,
        children: [
          Home(),
          ImageLabelingScreen(),
          VoceSabiaList(),
          MapLista(),
          ChatScreen(),
          TranslationTutorial(),
        ],
        onPageChanged: setPaginaAtual,
      ),

      drawer: Drawer(
        child: ListView(
            padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'Seções de navegação',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),

            ListTile(
              leading: Icon(Icons.home),
              title: const Text('Home'),
              selected: paginaAtual == 0,
              onTap: () {
                _mudarPagina(0);
              },
            ),

            ListTile(
              leading: Icon(Icons.image),
                title: const Text('Imagem'),
                selected: paginaAtual == 1,
                onTap: () {
                  _mudarPagina(1);
                },
            ),

            ListTile(
              leading: Icon(Icons.lightbulb),
              title: const Text('Voce Sabia?'),
              selected: paginaAtual == 2,
              onTap: () {
                _mudarPagina(2);
              },
            ),

            ListTile(
              leading: Icon(Icons.map),
              title: const Text('Mapa'),
              selected: paginaAtual == 3,
              onTap: () {
                _mudarPagina(3);
              },
            ),

            ListTile(
              leading: Icon(Icons.chat),
              title: const Text('Chat'),
              selected: paginaAtual == 4,
              onTap: () {
                _mudarPagina(4);
              },
            ),


            ListTile(
              leading: Icon(Icons.g_translate),
              title: const Text('Tradutor'),
              selected: paginaAtual == 5,
              onTap: () {
                _mudarPagina(5);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    pc = PageController(initialPage:  paginaAtual);
  }

  setPaginaAtual(pagina){
    setState(() {
      paginaAtual = pagina;
    });
  }

  //Função para trocar página pelo Drawer
  void _mudarPagina(int pagina) {
    Navigator.pop(context);
    pc?.jumpToPage(pagina);
  }
}
