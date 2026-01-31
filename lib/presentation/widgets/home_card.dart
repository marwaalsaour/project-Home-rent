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
<<<<<<< HEAD
                      : "https://via.placeholder.com/400x200?text=No+Image",
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 200,
                    color: Colors.grey.shade300,
                    alignment: Alignment.center,
                    child: const Icon(Icons.broken_image, size: 60),
                  ),
=======
                      : "https://via.placeholder.com/400x200",
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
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
<<<<<<< HEAD
                          favoriteCubit.toggleFavorite(home);
=======
                          context.read<FavoriteCubit>().toggleFavorite(home);
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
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
<<<<<<< HEAD
=======
                  // 🏷 التصنيف + التقييم
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
<<<<<<< HEAD
                            horizontal: 8, vertical: 4),
=======
                          horizontal: 8,
                          vertical: 4,
                        ),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
<<<<<<< HEAD

=======
                        child: Text(
                          home.category,
                          style: TextStyle(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.star, color: Colors.amber[600], size: 18),
                      Text(
<<<<<<< HEAD
                        home.rating.toStringAsFixed(1),
=======
                        home.rating.toString(),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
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
<<<<<<< HEAD
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
=======
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
                  ),

                  const SizedBox(height: 4),

<<<<<<< HEAD
=======
                  // 📍 المدينة
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
                  Text(
                    "${home.city}, ${home.governorate}",
                    style: TextStyle(color: Colors.grey[600]),
                  ),

                  const SizedBox(height: 6),

<<<<<<< HEAD
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${home.pricePerDay} \$ / day",
                        style: const TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "${home.area} m²",
                        style: const TextStyle(
                          color: Colors.blueGrey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
=======
                  // 💰 السعر
                  Text(
                    "${home.pricePerDay} \$ / day",
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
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
