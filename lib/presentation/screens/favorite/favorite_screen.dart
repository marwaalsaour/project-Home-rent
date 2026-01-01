import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/cubit/favorites/favorite_cubit.dart';
import '../../widgets/home_card.dart';
import '../../widgets/main_app_bar.dart';
import '../../../l10n/app_localizations.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      body: BlocBuilder<FavoriteCubit, List>(
        builder: (context, favorites) {
          if (favorites.isEmpty) {
            return Center(
              child: Text(
                'Not found favorite homes',
                style: const TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final home = favorites[index];
              return HomeCard(home: home);
            },
          );
        },
      ),
    );
  }
}
