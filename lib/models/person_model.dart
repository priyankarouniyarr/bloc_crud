import 'package:cloud_firestore/cloud_firestore.dart';

class Person {
  final String id;
  final String name;
  final String email;
  final int age;
  final Timestamp createdAt;

  Person({
    required this.id,
    required this.name,
    required this.email,
    required this.age,
    required this.createdAt,
  });

  factory Person.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Person(
      id: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      age: (data['age'] ?? 0) as int,
      createdAt: data['createdAt'] ?? Timestamp.now(),
    );
  }

  Map<String, dynamic> toMap() => {
    'name': name,
    'email': email,
    'age': age,
    'createdAt': createdAt,
  };
}
