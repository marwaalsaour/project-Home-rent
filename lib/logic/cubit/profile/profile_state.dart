import 'package:equatable/equatable.dart';

class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final String name;
  final String phone;
  final String imageUrl;
  final bool isOwner; // مؤجر أو مستأجر

  const ProfileLoaded({
    required this.name,
    required this.phone,
    required this.imageUrl,
    required this.isOwner,
  });

  @override
  List<Object?> get props => [name, phone, imageUrl, isOwner];
}

class ProfileError extends ProfileState {
  final String message;
  const ProfileError(this.message);

  @override
  List<Object?> get props => [message];
}
