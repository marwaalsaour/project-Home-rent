<<<<<<< HEAD
abstract class ProfileState {}
=======
import 'package:equatable/equatable.dart';

class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final String name;
  final String phone;
  final String imageUrl;
<<<<<<< HEAD
  final bool isOwner;

  ProfileLoaded({
=======
  final bool isOwner; // مؤجر أو مستأجر

  const ProfileLoaded({
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
    required this.name,
    required this.phone,
    required this.imageUrl,
    required this.isOwner,
  });
<<<<<<< HEAD
=======

  @override
  List<Object?> get props => [name, phone, imageUrl, isOwner];
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
}

class ProfileError extends ProfileState {
  final String message;
<<<<<<< HEAD
  ProfileError(this.message);
=======
  const ProfileError(this.message);

  @override
  List<Object?> get props => [message];
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
}
