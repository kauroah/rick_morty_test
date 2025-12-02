import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/characters_bloc.dart';
import '../bloc/characters_state.dart';
import '../favorites/favorites_cubit.dart';
import '../widgets/character_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesCubit = context.watch<FavoritesCubit>();
    final sortMode = favoritesCubit.state.sortMode;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              const Text('Sort by:'),
              const SizedBox(width: 12),
              DropdownButton<FavoritesSortMode>(
                value: sortMode,
                items: const [
                  DropdownMenuItem(
                    value: FavoritesSortMode.name,
                    child: Text('Name'),
                  ),
                  DropdownMenuItem(
                    value: FavoritesSortMode.status,
                    child: Text('Status'),
                  ),
                ],
                onChanged: (mode) {
                  if (mode != null) {
                    context.read<FavoritesCubit>().changeSortMode(mode);
                  }
                },
              ),
            ],
          ),
        ),
        Expanded(
          child: BlocBuilder<CharactersBloc, CharactersState>(
            builder: (context, charactersState) {
              final allChars = charactersState.characters;
              final favs =
                  favoritesCubit.buildSortedFavorites(allChars);

              if (favs.isEmpty) {
                return const Center(
                  child: Text('No favorites yet'),
                );
              }

              return ListView.builder(
                itemCount: favs.length,
                itemBuilder: (context, index) {
                  final character = favs[index];
                  return CharacterCard(
                    character: character,
                    isFavorite: true,
                    onFavoriteTap: () => context
                        .read<FavoritesCubit>()
                        .toggleFavorite(character.id),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
