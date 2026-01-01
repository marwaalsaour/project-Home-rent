import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:animate_do/animate_do.dart'; // ✨ أنيميشن الحقول
import '../../../l10n/app_localizations.dart';
import '../../../logic/cubit/auth/auth_cubit.dart';
import '../../../logic/cubit/auth/auth_state.dart';
import '../../../logic/cubit/theme_cubit.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _birthDateController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  File? _userImage;
  File? _idCard;
  bool _isLoading = false;

  Future<void> _pickProfileImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => _userImage = File(picked.path));
  }

  Future<void> _pickIdCard() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => _idCard = File(picked.path));
  }

  Future<void> _pickBirthDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1900, 1, 1),
      lastDate: DateTime(2005, 12, 31),
    );
    if (picked != null) {
      _birthDateController.text =
          "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
    }
  }

  void _registerUser() {
    if (_formKey.currentState!.validate()) {
      if (_userImage == null || _idCard == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please upload both your photos")),
        );
        return;
      }

      final firstName = _firstNameController.text.trim();
      final lastName = _lastNameController.text.trim();
      final phone = _phoneController.text.trim();
      final birthDate = _birthDateController.text.trim();
      final password = _passwordController.text.trim();
      final confirmPassword = _confirmPasswordController.text.trim();

      setState(() => _isLoading = true);

      context.read<AuthCubit>().register(
        first_name: firstName,
        last_name: lastName,
        phone: phone,
        birth_date: birthDate,
        password: password,
        confirmPassword: confirmPassword,
        profile_image: _userImage!,
        id_card: _idCard!,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(title: Text(t.register), centerTitle: true),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            setState(() => _isLoading = false);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Account created successfully ✅")),
            );
            Navigator.pushReplacementNamed(context, '/login');
          } else if (state is AuthError) {
            setState(() => _isLoading = false);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Error: ${state.message}")));
          }
        },
        builder: (context, state) {
          if (state is AuthLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    FadeInDown(
                      duration: const Duration(milliseconds: 500),
                      child: Image.asset(
                        'assets/images/logo-dark.png',
                        height: 70,
                      ),
                    ),
                    const SizedBox(height: 30),

                    // 👤 First Name + Last Name on same row
                    FadeInUp(
                      delay: const Duration(milliseconds: 200),
                      child: Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _firstNameController,
                              label: t.first_name,
                              icon: Icons.person_outline_rounded,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildTextField(
                              controller: _lastNameController,
                              label: t.last_name,
                              icon: Icons.person_outline_rounded,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),

                    FadeInUp(
                      delay: const Duration(milliseconds: 300),
                      child: _buildTextField(
                        controller: _phoneController,
                        label: t.phoneNumber,
                        icon: Icons.phone_android_rounded,
                        keyboardType: TextInputType.phone,
                      ),
                    ),
                    const SizedBox(height: 15),

                    FadeInUp(
                      delay: const Duration(milliseconds: 400),
                      child: _buildTextField(
                        controller: _birthDateController,
                        label: t.birth_date,
                        icon: Icons.date_range_rounded,
                        readOnly: true,
                        onTap: _pickBirthDate,
                      ),
                    ),
                    const SizedBox(height: 15),

                    FadeInUp(
                      delay: const Duration(milliseconds: 500),
                      child: _buildTextField(
                        controller: _passwordController,
                        label: t.password,
                        icon: Icons.lock_outline_rounded,
                        obscureText: true,
                      ),
                    ),
                    const SizedBox(height: 15),

                    FadeInUp(
                      delay: const Duration(milliseconds: 600),
                      child: _buildTextField(
                        controller: _confirmPasswordController,
                        label: t.confirmPassword,
                        icon: Icons.lock_person_outlined,
                        obscureText: true,
                      ),
                    ),
                    const SizedBox(height: 25),

                    FadeInUp(
                      delay: const Duration(milliseconds: 700),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: _pickProfileImage,
                              child: _buildUploadBox(
                                theme,
                                _userImage,
                                "Profile Photo",
                                Icons.camera_alt_outlined,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: GestureDetector(
                              onTap: _pickIdCard,
                              child: _buildUploadBox(
                                theme,
                                _idCard,
                                "ID Card",
                                Icons.credit_card_rounded,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),

                    FadeInUp(
                      delay: const Duration(milliseconds: 800),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: _isLoading ? 60 : double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _registerUser,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.colorScheme.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  height: 25,
                                  width: 25,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 3,
                                  ),
                                )
                              : const Text(
                                  "Create Account",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    bool readOnly = false,
    TextInputType keyboardType = TextInputType.text,
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      readOnly: readOnly,
      onTap: onTap,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        filled: true,
        fillColor: theme.cardColor.withOpacity(0.9),
        labelText: label,
        prefixIcon: Icon(icon, color: theme.colorScheme.primary),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) =>
          value == null || value.isEmpty ? "Required field" : null,
    );
  }

  Widget _buildUploadBox(
    ThemeData theme,
    File? image,
    String text,
    IconData icon,
  ) {
    return Container(
      height: 60,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: theme.cardColor.withOpacity(0.9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.secondary.withOpacity(0.7),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              image == null ? text : "Selected ✅",
              style: TextStyle(color: theme.colorScheme.primary, fontSize: 15),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
