import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/characters_repository.dart';
import '../../data/character_model.dart';
import 'characters_event.dart';
import 'characters_state.dart';

class CharactersBloc extends Bloc<CharactersEvent, CharactersState> {
  final CharactersRepository repository;

  int _currentPage = 1;

  CharactersBloc({required this.repository}) : super(const CharactersState()) {
    on<CharactersStarted>(_onStarted);
    on<CharactersFetchedNextPage>(_onFetchedNextPage);
    on<CharactersRefreshed>(_onRefreshed);
  }

  Future<void> _onStarted(
    CharactersStarted event,
    Emitter<CharactersState> emit,
  ) async {
    emit(state.copyWith(status: CharactersStatus.loading));

    // 1) Try cached characters first (offline support)
    final cached = await repository.loadCachedCharacters();
    if (cached.isNotEmpty) {
      emit(state.copyWith(
        status: CharactersStatus.success,
        characters: cached,
        hasReachedMax: false,
      ));
    }

    // 2) Then load first page from API (if online). Errors fall back to cache.
    try {
      _currentPage = 1;
      final page = await repository.fetchCharactersPage(_currentPage);
      final newList = page.characters;

      await repository.cacheCharacters(newList);

      emit(
        state.copyWith(
          status: CharactersStatus.success,
          characters: newList,
          hasReachedMax: !page.hasMore,
          errorMessage: null,
        ),
      );
    } catch (e) {
      if (cached.isEmpty) {
        emit(
          state.copyWith(
            status: CharactersStatus.failure,
            errorMessage: e.toString(),
          ),
        );
      }
    }
  }

  Future<void> _onFetchedNextPage(
    CharactersFetchedNextPage event,
    Emitter<CharactersState> emit,
  ) async {
    if (state.hasReachedMax || state.status == CharactersStatus.loading) return;

    emit(state.copyWith(status: CharactersStatus.loading));
    try {
      _currentPage += 1;
      final page = await repository.fetchCharactersPage(_currentPage);
      final all = List<Character>.from(state.characters)..addAll(page.characters);

      await repository.cacheCharacters(all);

      emit(
        state.copyWith(
          status: CharactersStatus.success,
          characters: all,
          hasReachedMax: !page.hasMore,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CharactersStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshed(
    CharactersRefreshed event,
    Emitter<CharactersState> emit,
  ) async {
    emit(state.copyWith(status: CharactersStatus.loading));
    try {
      _currentPage = 1;
      final page = await repository.fetchCharactersPage(_currentPage);
      await repository.cacheCharacters(page.characters);

      emit(
        state.copyWith(
          status: CharactersStatus.success,
          characters: page.characters,
          hasReachedMax: !page.hasMore,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CharactersStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
