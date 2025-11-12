import 'package:equatable/equatable.dart';
import 'package:bloc_crud/models/person_model.dart';

abstract class PersonEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchPersons extends PersonEvent {
  final bool refresh;
  FetchPersons({this.refresh = false});

  @override
  List<Object?> get props => [refresh];
}

class CreatePersonEvent extends PersonEvent {
  final Person person;
  CreatePersonEvent(this.person);

  @override
  List<Object?> get props => [person];
}

class UpdatePersonEvent extends PersonEvent {
  final String id;
  final Map<String, dynamic> data;
  UpdatePersonEvent(this.id, this.data);

  @override
  List<Object?> get props => [id, data];
}

class DeletePersonEvent extends PersonEvent {
  final String id;
  DeletePersonEvent(this.id);

  @override
  List<Object?> get props => [id];
}
