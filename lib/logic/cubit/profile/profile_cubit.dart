import 'package:flutter_bloc/flutter_bloc.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  Future<void> loadProfile() async {
    try {
      emit(ProfileLoading());
      await Future.delayed(const Duration(seconds: 1)); // محاكاة انتظار API

      emit(
        ProfileLoaded(
          name: "Alex Doe",
          phone: "+1 123-456-7890",
          imageUrl: "https://i.pravatar.cc/300?img=5",
          isOwner: true,
        ),
      );
    } catch (e) {
      emit(ProfileError("Failed to load profile: $e"));
    }
  }

  // ✏️ تعديل البيانات الشخصية (لاحقًا)
  Future<void> updateProfile({
    required String name,
    required String phone,
  }) async {
    try {
      emit(ProfileLoading());
      await Future.delayed(const Duration(seconds: 1));
      emit(
        ProfileLoaded(
          name: name,
          phone: phone,
          imageUrl: "https://i.pravatar.cc/300?img=5",
          isOwner: true,
        ),
      );
    } catch (e) {
      emit(ProfileError("Failed to update profile: $e"));
    }
  }
}
