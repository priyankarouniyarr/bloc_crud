import 'dart:async';
import 'person_event.dart';
import 'person_state.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_crud/models/person_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:bloc_crud/repoistery/person_repository.dart';

class PersonBloc extends Bloc<PersonEvent, PersonState> {
  final PersonRepository repository;
  final int pageSize;

  PersonBloc({required this.repository, this.pageSize = 10})
    : super(PersonInitial()) {
    on<FetchPersons>(_onFetchPersons);
    on<CreatePersonEvent>(_onCreate);
    on<UpdatePersonEvent>(_onUpdate);
    on<DeletePersonEvent>(_onDelete);
  }

  Future<void> _onFetchPersons(
    FetchPersons event,
    Emitter<PersonState> emit,
  ) async {
    try {
      final currentState = state;

      if (event.refresh || currentState is PersonInitial) {
        emit(PersonLoading());
        final result = await repository.fetchPersonsWithCursor();
        final persons = result['persons'] as List<Person>;
        final lastDoc = result['lastDoc'] as DocumentSnapshot?;
        final hasMore = persons.length == pageSize;
        emit(
          PersonLoadSuccess(
            persons: persons,
            hasReachedMax: !hasMore,
            lastDoc: lastDoc,
          ),
        );
        return;
      }

      if (currentState is PersonLoadSuccess && !currentState.hasReachedMax) {
        final lastDoc = currentState.lastDoc;
        if (lastDoc == null) {
          emit(currentState.copyWith(hasReachedMax: true));
          return;
        }
        final result = await repository.fetchPersonsWithCursor(
          startAfter: lastDoc,
        );
        final newPersons = result['persons'] as List<Person>;
        final newLastDoc = result['lastDoc'] as DocumentSnapshot?;
        final hasMore = newPersons.length == pageSize;

        final all = List<Person>.from(currentState.persons)..addAll(newPersons);
        emit(
          PersonLoadSuccess(
            persons: all,
            hasReachedMax: !hasMore,
            lastDoc: newLastDoc,
          ),
        );
      }
    } catch (e) {
      emit(PersonOperationFailure(e.toString()));
    }
  }

  Future<void> _onCreate(
    CreatePersonEvent event,
    Emitter<PersonState> emit,
  ) async {
    try {
      await repository.createPerson(event.person);
      // after create, refresh list to show new item
      add(FetchPersons(refresh: true));
    } catch (e) {
      emit(PersonOperationFailure(e.toString()));
    }
  }

  Future<void> _onUpdate(
    UpdatePersonEvent event,
    Emitter<PersonState> emit,
  ) async {
    try {
      await repository.updatePerson(event.id, event.data);
      add(FetchPersons(refresh: true));
    } catch (e) {
      emit(PersonOperationFailure(e.toString()));
    }
  }

  Future<void> _onDelete(
    DeletePersonEvent event,
    Emitter<PersonState> emit,
  ) async {
    try {
      await repository.deletePerson(event.id);
      add(FetchPersons(refresh: true));
    } catch (e) {
      emit(PersonOperationFailure(e.toString()));
    }
  }
}
