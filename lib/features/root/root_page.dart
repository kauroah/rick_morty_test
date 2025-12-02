import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../characters/presentation/pages/characters_page.dart';
import '../characters/presentation/pages/favorites_page.dart';
import 'theme_cubit.dart';

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rick & Morty'),
        actions: [
          IconButton(
            onPressed: () => themeCubit.toggleTheme(),
            icon: Icon(themeCubit.state ? Icons.dark_mode : Icons.light_mode),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: const [
          CharactersPage(),
          FavoritesPage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (idx) => setState(() => _currentIndex = idx),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person_search),
            label: 'Characters',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
