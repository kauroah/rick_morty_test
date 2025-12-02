import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/characters_bloc.dart';
import '../bloc/characters_event.dart';
import '../bloc/characters_state.dart';
import '../favorites/favorites_cubit.dart';
import '../widgets/character_card.dart';

class CharactersPage extends StatefulWidget {
  const CharactersPage({super.key});

  @override
  State<CharactersPage> createState() => _CharactersPageState();
}

class _CharactersPageState extends State<CharactersPage> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);

    // Trigger initial load
    context.read<CharactersBloc>().add(CharactersStarted());
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final current = _scrollController.position.pixels;
    if (current >= maxScroll - 300) {
      context.read<CharactersBloc>().add(CharactersFetchedNextPage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CharactersBloc, CharactersState>(
      builder: (context, state) {
        if (state.status == CharactersStatus.loading &&
            state.characters.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == CharactersStatus.failure &&
            state.characters.isEmpty) {
          return Center(
            child: Text(state.errorMessage ?? 'Something went wrong'),
          );
        }

        final favoritesCubit = context.watch<FavoritesCubit>();
        final favoriteIds = favoritesCubit.state.favoriteIds;

        return RefreshIndicator(
          onRefresh: () async {
            context.read<CharactersBloc>().add(CharactersRefreshed());
          },
          child: ListView.builder(
            controller: _scrollController,
            itemCount: state.characters.length +
                ((state.status == CharactersStatus.loading &&
                        state.characters.isNotEmpty)
                    ? 1
                    : 0),
            itemBuilder: (context, index) {
              if (index >= state.characters.length) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final character = state.characters[index];
              final isFavorite = favoriteIds.contains(character.id);

              return CharacterCard(
                character: character,
                isFavorite: isFavorite,
                onFavoriteTap: () =>
                    context.read<FavoritesCubit>().toggleFavorite(character.id),
              );
            },
          ),
        );
      },
    );
  }
}
