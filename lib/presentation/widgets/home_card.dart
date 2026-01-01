import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/home.dart';
import '../../../logic/cubit/favorites/favorite_cubit.dart';
import '../screens/home/apartment_details.dart';
import 'app_widgets.dart';

class HomeCard extends StatelessWidget {
  final Home home;
  const HomeCard({super.key, required this.home});

  @override
  Widget build(BuildContext context) {
    final favoriteCubit = context.read<FavoriteCubit>();
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => HomeDetailsScreen(home: home)),
        );
      },
      child: Card(
        elevation: 3,
        margin: const EdgeInsets.only(bottom: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.hardEdge,
        color: theme.cardColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                  home.images.isNotEmpty
                      ? home.images.first
                      : "https://via.placeholder.com/400x200",
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: BlocBuilder<FavoriteCubit, List<Home>>(
                    builder: (context, favorites) {
                      final isFav = favorites.contains(home);
                      return FavoriteButton(
                        isFavorite: isFav,
                        onToggle: () {
                          context.read<FavoriteCubit>().toggleFavorite(home);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🏷 التصنيف + التقييم
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          home.category,
                          style: TextStyle(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.star, color: Colors.amber[600], size: 18),
                      Text(
                        home.rating.toString(),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  Text(
                    home.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // 📍 المدينة
                  Text(
                    "${home.city}, ${home.governorate}",
                    style: TextStyle(color: Colors.grey[600]),
                  ),

                  const SizedBox(height: 6),

                  // 💰 السعر
                  Text(
                    "${home.pricePerDay} \$ / day",
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
