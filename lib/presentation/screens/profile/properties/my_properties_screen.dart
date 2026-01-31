import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
<<<<<<< HEAD
import 'package:rent/presentation/screens/profile/properties/pending_requests_screen.dart';
import '../../../../core/app_theme.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../logic/cubit/home/home_cubit.dart';
import '../../../../logic/cubit/home/home_state.dart';
import '../../../../logic/cubit/profile/profile_cubit.dart';
=======

import '../../../../core/app_theme.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../logic/cubit/home/home_cubit.dart';
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
import '../../../widgets/app_widgets.dart';
import '../../../widgets/home_card.dart';
import 'add_property_screen.dart';

class MyPropertiesScreen extends StatelessWidget {
  const MyPropertiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final cubit = context.read<HomeCubit>();

=======
    final theme = Theme.of(context);
    final t = AppLocalizations.of(context)!;
    final cubit = context.read<HomeCubit>();

    final myHomes = cubit.allHomes
        .where((h) => h.owner?.name == "Alex Doe")
        .toList();

>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
    return Scaffold(
      appBar: AppBar(
        title: Text(t.myProperties),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
<<<<<<< HEAD
        actions: [
          IconButton(
            icon: const Icon(Icons.pending_actions_rounded),
            tooltip: t.pendingRequests,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PendingRequestsScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => cubit.refreshHomes(),
          ),
        ],

      ),
      body: RefreshIndicator(
        onRefresh: () => cubit.refreshHomes(),
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is HomeError) {
              return Center(child: Text(state.message));
            }

            if (state is HomeLoaded) {
              // 🟢 نحصل على userId للمستخدم الحالي
              final userId = context.read<ProfileCubit>().userId;

              // 🔹 فلترة المنازل فقط التي أضافها المستخدم الحالي
              final myHomes = state.homes
                  .where((home) => home.owner?.id == userId)
                  .toList();

              if (myHomes.isEmpty) {
                return Center(
                  child: Text(
                    t.noPropertiesYet,
                    style: TextStyle(color: theme.hintColor, fontSize: 16),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: myHomes.length,
                itemBuilder: (context, index) {
                  final home = myHomes[index];
                  return Column(
                    children: [
                      HomeCard(home: home),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          AppActionButton(
                            label: t.edit,
                            icon: Icons.edit,
                            color: AppTheme.blue,
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      AddPropertyScreen(homeToEdit: home),
                                ),
                              );
                            },
                          ),
                          AppActionButton(
                            label: t.delete,
                            icon: Icons.delete,
                            color: Colors.redAccent,
                            onPressed: () async {
                              await cubit.deleteHomeFromServer(home.id!);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(t.propertyDeleted)),
                              );
                            },
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                    ],
                  );
                },
              );
            }

            return const SizedBox();
          },
        ),
      ),
=======
      ),
      body: myHomes.isEmpty
          ? Center(
              child: Text(
                t.noPropertiesYet,
                style: TextStyle(color: theme.hintColor, fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: myHomes.length,
              itemBuilder: (context, index) {
                final home = myHomes[index];
                return Column(
                  children: [
                    HomeCard(home: home),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        AppActionButton(
                          label: t.edit,
                          icon: Icons.edit,
                          color: AppTheme.blue,
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    AddPropertyScreen(homeToEdit: home),
                              ),
                            );
                          },
                        ),
                        AppActionButton(
                          label: t.delete,
                          icon: Icons.delete,
                          color: Colors.redAccent,
                          onPressed: () {
                            cubit.deleteHome(home.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(t.propertyDeleted)),
                            );
                          },
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                  ],
                );
              },
            ),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
      floatingActionButton: AppActionButton.fab(
        icon: Icons.add,
        label: t.addProperty,
        color: AppTheme.blue,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddPropertyScreen()),
          );
        },
      ),
    );
  }
}
