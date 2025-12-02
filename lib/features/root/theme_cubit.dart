import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty_test/features/characters/data/local_storage_service.dart';

class ThemeCubit extends Cubit<bool> {
  final LocalStorageService localStorage;

  ThemeCubit(this.localStorage) : super(false) {
    _init();
  }

  Future<void> _init() async {
    final isDark = await localStorage.loadIsDarkTheme();
    emit(isDark);
  }

  Future<void> toggleTheme() async {
    final newValue = !state;
    emit(newValue);
    await localStorage.saveIsDarkTheme(newValue);
  }
}
