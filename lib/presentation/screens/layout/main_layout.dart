import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/app_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../../logic/cubit/navigation/nav_cubit.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/chat/chat_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../widgets/main_app_bar.dart';
import '../favorite/favorite_screen.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NavCubit(),
      child: BlocBuilder<NavCubit, int>(
        builder: (context, index) {
          final cubit = context.read<NavCubit>();
          final theme = Theme.of(context);
          final t = AppLocalizations.of(context)!;

          final screens = [
            HomeScreen(),
            FavoriteScreen(),
            ChatScreen(),
            ProfileScreen(),
          ];

          // 🎨 ألوان الوضع الليلي والنهاري
          final isDark = theme.brightness == Brightness.dark;
          final bgColor = isDark ? const Color(0xFF102A43) : Colors.white;
          final iconActive = isDark ? AppTheme.lightBlue : AppTheme.darkBlue;
          final iconInactive = isDark
              ? Colors.white.withOpacity(0.7)
              : Colors.black.withOpacity(0.5);

          final List<String> appBarKeys = [
            t.home,
            t.favorites,
            t.chat,
            t.profile,
          ];
          return Scaffold(
            backgroundColor: theme.scaffoldBackgroundColor,

            appBar: MainAppBar(
              translationKey:
                  appBarKeys[index], // سيتغير العنوان تلقائياً مع تغير index
            ),
            body: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: screens[index],
            ),

            bottomNavigationBar: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(
                    icon: Icons.home_filled,
                    index: 0,
                    current: index,
                    onTap: () => cubit.changePage(0),
                    activeColor: iconActive,
                    inactiveColor: iconInactive,
                  ),
                  _buildNavItem(
                    icon: Icons.favorite_outline_rounded,
                    index: 1,
                    current: index,
                    onTap: () => cubit.changePage(1),
                    activeColor: iconActive,
                    inactiveColor: iconInactive,
                  ),
                  _buildNavItem(
                    icon: Icons.chat_bubble_outline_rounded,
                    index: 2,
                    current: index,
                    onTap: () => cubit.changePage(2),
                    activeColor: iconActive,
                    inactiveColor: iconInactive,
                  ),
                  _buildNavItem(
                    icon: Icons.person_outline_rounded,
                    index: 3,
                    current: index,
                    onTap: () => cubit.changePage(3),
                    activeColor: iconActive,
                    inactiveColor: iconInactive,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required int index,
    required int current,
    required VoidCallback onTap,
    required Color activeColor,
    required Color inactiveColor,
  }) {
    final bool isActive = index == current;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        scale: isActive ? 1.2 : 1.0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutBack,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isActive ? activeColor : inactiveColor, size: 28),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: 3,
              width: isActive ? 22 : 0,
              decoration: BoxDecoration(
                color: isActive ? activeColor : Colors.transparent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
