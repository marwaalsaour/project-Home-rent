abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final String name;
  final String phone;
  final String imageUrl;
  final bool isOwner;

  ProfileLoaded({
    required this.name,
    required this.phone,
    required this.imageUrl,
    required this.isOwner,
  });
}

class ProfileError extends ProfileState {
  final String message;
  ProfileError(this.message);
}
