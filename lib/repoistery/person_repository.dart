import 'package:bloc_crud/models/person_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PersonRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String collection = 'persons';

  Future<List<Person>> fetchPersons({DocumentSnapshot? startAfter}) async {
    Query q = _db.collection(collection).orderBy('createdAt', descending: true);

    if (startAfter != null) q = q.startAfterDocument(startAfter);

    final snap = await q.get();
    return snap.docs.map((d) => Person.fromDoc(d)).toList();
  }

  Future<Map<String, dynamic>> fetchPersonsWithCursor({
    DocumentSnapshot? startAfter,
  }) async {
    Query q = _db.collection(collection).orderBy('createdAt', descending: true);

    if (startAfter != null) q = q.startAfterDocument(startAfter);

    final snap = await q.get();
    final persons = snap.docs.map((d) => Person.fromDoc(d)).toList();
    final lastDoc = snap.docs.isNotEmpty ? snap.docs.last : null;
    return {'persons': persons, 'lastDoc': lastDoc};
  }

  Future<void> createPerson(Person p) async {
    await _db.collection(collection).add(p.toMap());
  }

  Future<void> updatePerson(String id, Map<String, dynamic> data) async {
    await _db.collection(collection).doc(id).update(data);
  }

  Future<void> deletePerson(String id) async {
    await _db.collection(collection).doc(id).delete();
  }
}
