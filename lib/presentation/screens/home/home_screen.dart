import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rent/data/repository/home_repository_impl.dart';
import '../../../l10n/app_localizations.dart';
import '../../../logic/cubit/home/home_cubit.dart';
import '../../../logic/cubit/home/home_state.dart';
import '../../../logic/cubit/favorites/favorite_cubit.dart';
<<<<<<< HEAD
import '../../../logic/cubit/profile/profile_cubit.dart';
=======
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
import '../../widgets/home_card.dart';
import '../../widgets/home_filter_sheet.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = "All";
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);
    final t = AppLocalizations.of(context)!;

    return BlocProvider(
<<<<<<< HEAD
      create: (_) => HomeCubit(HomeRepositoryImpl(),context.read<ProfileCubit>())..loadHomes(),
=======
      create: (_) => HomeCubit(HomeRepositoryImpl())..loadHomes(),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final cubit = context.read<HomeCubit>();

          return Scaffold(
            backgroundColor: theme.scaffoldBackgroundColor,
            body: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: (value) => cubit.searchHomes(value),
                            decoration: InputDecoration(
                              hintText: "Search for properties...",
                              prefixIcon: const Icon(Icons.search),
                              filled: true,
                              fillColor: isDark
                                  ? Colors.grey.shade900
                                  : Colors.grey.shade200,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 0,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        CircleAvatar(
                          backgroundColor: theme.colorScheme.primary,
                          child: IconButton(
                            icon: const Icon(
                              Icons.filter_alt,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              showModalBottomSheet(
                                context: context,
                                backgroundColor: theme.dialogBackgroundColor,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(22),
                                  ),
                                ),
                                builder: (_) => const HomeFilterSheet(),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        _buildCategoryButton(
                          context,
                          cubit,
                          t.all,
                          Icons.clear_all_outlined,
                        ),
                        const SizedBox(width: 10),

                        _buildCategoryButton(
                          context,
                          cubit,
                          t.house,
                          Icons.home_outlined,
                        ),
                        const SizedBox(width: 10),
                        _buildCategoryButton(
                          context,
                          cubit,
                          t.apartment,
                          Icons.apartment,
                        ),
                        const SizedBox(width: 10),
                        _buildCategoryButton(
                          context,
                          cubit,
                          t.villa,
                          Icons.villa,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      t.recommended,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onBackground,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  Expanded(child: _buildContent(state, context)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoryButton(
    BuildContext context,
    HomeCubit cubit,
    String label,
    IconData icon,
  ) {
    final isSelected = selectedCategory == label;
    final theme = Theme.of(context);

    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected
            ? theme.colorScheme.primary
            : theme.colorScheme.surface,
        foregroundColor: isSelected
            ? Colors.white
            : theme.colorScheme.onSurface,
        side: BorderSide(
          color: isSelected ? theme.colorScheme.primary : theme.dividerColor,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: isSelected ? 2 : 0,
      ),
      onPressed: () {
        setState(() => selectedCategory = label);
<<<<<<< HEAD
=======
        cubit.filterByCategory(label);
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
      },
      icon: Icon(icon, size: 20),
      label: Text(label),
    );
  }

  Widget _buildContent(HomeState state, BuildContext context) {
    final theme = Theme.of(context);

    if (state is HomeLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is HomeLoaded) {
      if (state.homes.isEmpty) {
        return Center(
          child: Text(
            "No homes found",
            style: TextStyle(color: theme.colorScheme.onBackground),
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: state.homes.length,
        itemBuilder: (context, i) {
          final home = state.homes[i];
          return BlocProvider.value(
            value: context.read<FavoriteCubit>(),
            child: HomeCard(home: home),
          );
        },
      );
    }

    return const SizedBox.shrink();
  }
}
