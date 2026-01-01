import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rent/presentation/screens/auth/register.dart';
import 'package:rent/presentation/screens/layout/main_layout.dart';
import 'package:rent/test_connection.dart';
import 'core/api/api_service.dart';
import 'core/app_theme.dart';
import 'core/localization/app_localizations.dart';
import 'core/router.dart';
import 'data/repository/auth_repository.dart';
import 'data/repository/home_repository_impl.dart';
import 'l10n/app_localizations.dart';
import 'logic/cubit/Wallet/wallet_cubit.dart';
import 'logic/cubit/auth/auth_cubit.dart';
import 'logic/cubit/favorites/favorite_cubit.dart';
import 'logic/cubit/home/home_cubit.dart';
import 'logic/cubit/language_cubit.dart';
import 'logic/cubit/profile/booking_cubit.dart';
import 'logic/cubit/profile/profile_cubit.dart';
import 'logic/cubit/theme_cubit.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const Rentio());
}

class Rentio extends StatelessWidget {
  const Rentio({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => HomeCubit(HomeRepositoryImpl())..loadHomes(),
        ),
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => LanguageCubit()),
        BlocProvider(create: (_) => FavoriteCubit()),
        BlocProvider(create: (_) => ProfileCubit()),
        BlocProvider(create: (_) => BookingCubit()),
        BlocProvider(create: (_) => WalletCubit()),
        BlocProvider(create: (_) => AuthCubit(AuthRepository(ApiService()))),
      ],
      child: BlocBuilder<ThemeCubit, bool>(
        builder: (context, isDarkMode) {
          return BlocBuilder<LanguageCubit, Locale>(
            builder: (context, locale) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'RENTIO',
                theme: isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme,
                locale: locale,
                supportedLocales: const [Locale('en'), Locale('ar')],
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                initialRoute: '/onboarding',
                onGenerateRoute: AppRouter.generateRoute,
              );
            },
          );
        },
      ),
    );
  }
}
