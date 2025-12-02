import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'features/characters/data/characters_repository.dart';
import 'features/characters/data/local_storage_service.dart';
import 'features/characters/data/rick_morty_api_service.dart';
import 'features/characters/presentation/bloc/characters_bloc.dart';
import 'features/characters/presentation/favorites/favorites_cubit.dart';
import 'features/root/root_page.dart';
import 'features/root/theme_cubit.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final localStorage = LocalStorageService();
  final api = RickMortyApiService();
  final repo = CharactersRepository(api: api, local: localStorage);

  runApp(MyApp(
    repository: repo,
    localStorage: localStorage,
  ));
}

class MyApp extends StatelessWidget {
  final CharactersRepository repository;
  final LocalStorageService localStorage;

  const MyApp({
    super.key,
    required this.repository,
    required this.localStorage,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ThemeCubit(localStorage),
        ),
        BlocProvider(
          create: (_) => CharactersBloc(repository: repository),
        ),
        BlocProvider(
          create: (_) => FavoritesCubit(repository: repository),
        ),
      ],
      child: BlocBuilder<ThemeCubit, bool>(
        builder: (context, isDark) {
          return MaterialApp(
            title: 'Rick & Morty Characters',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
            home: const RootPage(),
          );
        },
      ),
    );
  }
}
