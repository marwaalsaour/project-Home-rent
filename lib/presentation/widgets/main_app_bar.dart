import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../l10n/app_localizations.dart';

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String translationKey;
  final List<Widget>? actions;
  final Color? backgroundColor;

  const MainAppBar({
    super.key,
    required this.translationKey,
    this.actions,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = AppLocalizations.of(context)!;

    final bgColor =
        backgroundColor ??
        (theme.brightness == Brightness.dark
            ? AppTheme.blue
            : AppTheme.darkBlue);

    return ClipPath(
      clipper: _CurvedAppBarClipper(),
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          boxShadow: [
            BoxShadow(
              color: bgColor.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: Text(
            _getTranslatedText(t, translationKey),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          actions: actions,
        ),
      ),
    );
  }

  String _getTranslatedText(AppLocalizations t, String key) {
    switch (key) {
      case 'home':
        return t.home;
      case 'favorites':
        return t.favorites;
      case 'Notification':
        return t.notifications;
      case 'profile':
        return t.myProfile;
      default:
        return key;
    }
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 10);
}

class _CurvedAppBarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 15);
    path.quadraticBezierTo(
      size.width / 2,
      size.height + 15,
      size.width,
      size.height - 15,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
