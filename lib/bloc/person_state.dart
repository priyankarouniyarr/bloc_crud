import 'package:equatable/equatable.dart';
import 'package:bloc_crud/models/person_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class PersonState extends Equatable {
  @override
  List<Object?> get props => [];
}

class PersonInitial extends PersonState {}

class PersonLoading extends PersonState {}

class PersonLoadSuccess extends PersonState {
  final List<Person> persons;
  final bool hasReachedMax;
  final DocumentSnapshot? lastDoc;

  PersonLoadSuccess({
    required this.persons,
    required this.hasReachedMax,
    required this.lastDoc,
  });

  PersonLoadSuccess copyWith({
    List<Person>? persons,
    bool? hasReachedMax,
    DocumentSnapshot? lastDoc,
  }) {
    return PersonLoadSuccess(
      persons: persons ?? this.persons,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      lastDoc: lastDoc ?? this.lastDoc,
    );
  }

  @override
  List<Object?> get props => [persons, hasReachedMax, lastDoc];
}

class PersonOperationFailure extends PersonState {
  final String message;
  PersonOperationFailure(this.message);

  @override
  List<Object?> get props => [message];
}
