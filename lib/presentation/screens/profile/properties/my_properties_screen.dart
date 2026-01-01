import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_theme.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../logic/cubit/home/home_cubit.dart';
import '../../../widgets/app_widgets.dart';
import '../../../widgets/home_card.dart';
import 'add_property_screen.dart';

class MyPropertiesScreen extends StatelessWidget {
  const MyPropertiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = AppLocalizations.of(context)!;
    final cubit = context.read<HomeCubit>();

    final myHomes = cubit.allHomes
        .where((h) => h.owner?.name == "Alex Doe")
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(t.myProperties),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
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
