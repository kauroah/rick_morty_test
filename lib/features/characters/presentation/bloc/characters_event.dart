import 'package:equatable/equatable.dart';

abstract class CharactersEvent extends Equatable {
  const CharactersEvent();

  @override
  List<Object?> get props => [];
}

class CharactersStarted extends CharactersEvent {}

class CharactersFetchedNextPage extends CharactersEvent {}

class CharactersRefreshed extends CharactersEvent {}
