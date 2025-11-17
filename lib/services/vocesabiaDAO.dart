import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../models/vocesabia.dart';

class VocesabiaDAO {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;


  Future<void> add(VoceSabia vocesabia) async {
    try {
      await _firestore.collection('vocesabia').add(vocesabia.toMap());
    } catch (e) {
      print('Erro ao adicionar: $e');
    }
  }


  Future<void> update(VoceSabia vocesabia) async {
    try {
      final snapshot = _firestore.collection('vocesabia').doc(vocesabia.id);
      await snapshot.update(vocesabia.toMap());
    } catch (e) {
      print('Erro ao alterar: $e');
    }
  }


  Future<void> delete(VoceSabia vocesabia) async {
    try {
      final snapshot = _firestore.collection('vocesabia').doc(vocesabia.id);
      await snapshot.delete();
    } catch (e) {
      print('Erro ao excluir: $e');
    }
  }


  Future<void> deleteById(String id) async {
    try {
      final snapshot = _firestore.collection('vocesabia').doc(id);
      await snapshot.delete();
    } catch (e) {
      print('Erro ao excluir: $e');
    }
  }


  Future<List<VoceSabia>> getList() async {
    final lista = <VoceSabia>[];
    try {
      final snapshot = await _firestore.collection('vocesabia').get();
      for (var doc in snapshot.docs) {
        lista.add(VoceSabia.fromMap(doc.data(), doc.id));
      }
    } catch (e) {
      print('Erro ao buscar lista: $e');
    }
    return lista;
  }
}
