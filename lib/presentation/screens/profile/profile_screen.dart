import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
<<<<<<< HEAD
import '../../../core/app_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../../logic/cubit/Wallet/wallet_cubit.dart';
import '../../../logic/cubit/language_cubit.dart';
import '../../../logic/cubit/theme_cubit.dart';
import '../../../logic/cubit/profile/profile_cubit.dart';
import '../../../logic/cubit/profile/profile_state.dart';
import '../profile/booking/my_booking_screen.dart';
import '../profile/properties/my_properties_screen.dart';
import '../../widgets/main_app_bar.dart';
=======
import 'package:rent/presentation/screens/profile/properties/my_properties_screen.dart';
import '../../../core/app_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../../logic/cubit/language_cubit.dart';
import '../../../logic/cubit/theme_cubit.dart';
import '../../widgets/main_app_bar.dart';
import 'booking/my_booking_screen.dart';
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
<<<<<<< HEAD
  File? _newImage;

  Future<void> _pickImage(BuildContext context, ProfileLoaded state) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      _newImage = File(picked.path);
      await context.read<ProfileCubit>().updateProfile(
        firstName: state.name.split(" ").first,
        lastName:
        state.name.split(" ").length > 1 ? state.name.split(" ")[1] : "",
        phone: state.phone,
        profileImage: _newImage,
      );

      // بعد التحديث، احفظ الصورة محليًا
      setState(() {}); // لتحديث الصورة فورًا
=======
  File? _profileImage;

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() => _profileImage = File(picked.path));

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Profile photo updated ✅")));
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
    }
  }

  @override
<<<<<<< HEAD
  void initState() {
    super.initState();
    context.read<ProfileCubit>().loadProfile();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final walletCubit = context.read<WalletCubit>();
=======
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
<<<<<<< HEAD
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ProfileError) {
            return Center(child: Text(state.message));
          }

          if (state is ProfileLoaded) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => _pickImage(context, state),
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 55,
                          backgroundColor: AppTheme.blue.withOpacity(0.1),
                          backgroundImage: _newImage != null
                              ? FileImage(_newImage!)
                              : (state.imageUrl.isNotEmpty
                              ? NetworkImage(state.imageUrl)
                              : const AssetImage("assets/images/user.jpg"))
                          as ImageProvider,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppTheme.blue,
                            ),
                            padding: const EdgeInsets.all(6),
                            child: const Icon(
                              Icons.camera_alt_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    state.name,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    state.phone,
                    style: TextStyle(fontSize: 15, color: theme.hintColor),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    " ${walletCubit.balance.toStringAsFixed(2)} ",
                    style: const TextStyle(color: Colors.green, fontSize: 16),
                  ),
                  const SizedBox(height: 30),

                  _buildProfileTile(
                    icon: Icons.apartment_rounded,
                    text: t.myProperties,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const MyPropertiesScreen()),
                    ),
                  ),
                  _buildProfileTile(
                    icon: Icons.calendar_today_rounded,
                    text: t.myBookings,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const MyBookingsScreen()),
                    ),
                  ),
                  _buildProfileTile(
                    icon: Icons.edit_note_rounded,
                    text: t.editProfile,
                    onTap: () => _showEditProfileDialog(context, state),
                  ),
                  const SizedBox(height: 8),

                  BlocBuilder<ThemeCubit, bool>(
                    builder: (context, isDarkMode) {
                      return Container(
                        margin: const EdgeInsets.only(top: 10),
                        decoration: BoxDecoration(
                          color: theme.cardColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: Icon(Icons.dark_mode_rounded,
                              color: theme.colorScheme.primary),
                          title: Text(t.darkMode),
                          trailing: Switch(
                            value: isDarkMode,
                            onChanged: (_) =>
                                context.read<ThemeCubit>().toggleTheme(),
                            activeColor: AppTheme.blue,
                          ),
                        ),
                      );
                    },
                  ),

                  BlocBuilder<LanguageCubit, Locale>(
                    builder: (context, locale) {
                      final currentLangCode = locale.languageCode;
                      return Container(
                        margin: const EdgeInsets.only(top: 10),
                        decoration: BoxDecoration(
                          color: theme.cardColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: Icon(Icons.language_rounded,
                              color: theme.colorScheme.primary),
                          title: Text(t.language),
                          trailing: Text(
                            currentLangCode == 'en' ? 'English' : 'العربية',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          onTap: () {
                            context.read<LanguageCubit>().toggleLanguage();
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text(currentLangCode == 'en'
                                  ? 'تم تغيير اللغة إلى العربية 🇸🇦'
                                  : 'Language changed to English 🇺🇸'),
                            ));
                          },
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),
                  Container(
                    margin: const EdgeInsets.only(top: 15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.redAccent),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.logout_rounded,
                          color: Colors.redAccent),
                      title: Text(t.logout,
                          style: const TextStyle(color: Colors.redAccent)),
                      onTap: () async {
                        await context.read<ProfileCubit>().logout();
                        Navigator.pushReplacementNamed(context, '/login');
                      },
=======
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: AppTheme.blue.withOpacity(0.1),
                    backgroundImage: _profileImage != null
                        ? FileImage(_profileImage!)
                        : const AssetImage("assets/images/user.jpg")
                              as ImageProvider,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppTheme.blue,
                      ),
                      padding: const EdgeInsets.all(6),
                      child: const Icon(
                        Icons.camera_alt_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
                    ),
                  ),
                ],
              ),
<<<<<<< HEAD
            );
          }

          return const SizedBox();
        },
=======
            ),

            const SizedBox(height: 12),
            Text(
              "Alex Doe",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "+1 123-456-7890",
              style: TextStyle(fontSize: 15, color: theme.hintColor),
            ),
            const SizedBox(height: 30),

            _buildProfileTile(
              icon: Icons.apartment_rounded,
              text: t.myProperties,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => MyPropertiesScreen()),
                );
              },
            ),
            _buildProfileTile(
              icon: Icons.calendar_today_rounded,
              text: t.myBookings,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => MyBookingsScreen()),
                );
              },
            ),
            _buildProfileTile(
              icon: Icons.edit_note_rounded,
              text: t.editProfile,
              onTap: () {},
            ),
            const SizedBox(height: 8),

            BlocBuilder<ThemeCubit, bool>(
              builder: (context, isDarkMode) {
                return Container(
                  margin: const EdgeInsets.only(top: 10),
                  decoration: BoxDecoration(
                    color: theme.cardColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Icon(
                      Icons.dark_mode_rounded,
                      color: theme.colorScheme.primary,
                    ),
                    title: Text(t.darkMode),
                    trailing: Switch(
                      value: isDarkMode,
                      onChanged: (_) =>
                          context.read<ThemeCubit>().toggleTheme(),
                      activeColor: AppTheme.blue,
                    ),
                  ),
                );
              },
            ),

            BlocBuilder<LanguageCubit, Locale>(
              builder: (context, locale) {
                final currentLangCode = locale.languageCode;

                return Container(
                  margin: const EdgeInsets.only(top: 10),
                  decoration: BoxDecoration(
                    color: theme.cardColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Icon(
                      Icons.language_rounded,
                      color: theme.colorScheme.primary,
                    ),
                    title: Text(t.language),
                    trailing: Text(
                      currentLangCode == 'en' ? 'English' : 'العربية',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    onTap: () {
                      context.read<LanguageCubit>().toggleLanguage();

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            currentLangCode == 'en'
                                ? 'تم تغيير اللغة إلى العربية 🇸🇦'
                                : 'Language changed to English 🇺🇸',
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            Container(
              margin: const EdgeInsets.only(top: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.redAccent),
              ),
              child: ListTile(
                leading: const Icon(
                  Icons.logout_rounded,
                  color: Colors.redAccent,
                ),
                title: Text(
                  t.logout,
                  style: const TextStyle(color: Colors.redAccent),
                ),
                onTap: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text("Logged out")));
                  Navigator.pushReplacementNamed(context, '/login');
                },
              ),
            ),
          ],
        ),
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
      ),
    );
  }

  Widget _buildProfileTile({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: theme.colorScheme.primary),
        title: Text(text, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
<<<<<<< HEAD

  void _showEditProfileDialog(BuildContext context, ProfileLoaded state) {
    final t = AppLocalizations.of(context)!;
    final nameController = TextEditingController(text: state.name);
    final phoneController = TextEditingController(text: state.phone);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t.editProfile),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: InputDecoration(labelText: t.name)),
            const SizedBox(height: 8),
            TextField(controller: phoneController, decoration: InputDecoration(labelText: t.phone)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(t.cancel)),
          TextButton(
            onPressed: () {
              final parts = nameController.text.split(" ");
              context.read<ProfileCubit>().updateProfile(
                firstName: parts.first,
                lastName: parts.length > 1 ? parts[1] : "",
                phone: phoneController.text,
              );
              Navigator.pop(context);
            },
            child: Text(t.save),
          ),
        ],
      ),
    );
  }
=======
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
}
