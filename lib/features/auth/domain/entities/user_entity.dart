import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String? phoneNumber;
  final String firstName;
  final String lastName;
  final String? profileImageUrl;
  final String? location;
  final String? handedness; // Left, Right, Ambidextrous
  final String? playStyle; // Aggressive, Defensive, Balanced, etc.
  final DateTime? dateOfBirth;
  final bool isEmailVerified;
  final bool isPhoneVerified;
  final bool hasCompletedOnboarding;
  final double? utprRating;
  final double? duprRating;
  final String? utprId;
  final String? duprId;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const UserEntity({
    required this.id,
    required this.email,
    this.phoneNumber,
    required this.firstName,
    required this.lastName,
    this.profileImageUrl,
    this.location,
    this.handedness,
    this.playStyle,
    this.dateOfBirth,
    required this.isEmailVerified,
    required this.isPhoneVerified,
    required this.hasCompletedOnboarding,
    this.utprRating,
    this.duprRating,
    this.utprId,
    this.duprId,
    this.createdAt,
    this.updatedAt,
  });

  String get fullName => '$firstName $lastName';

  bool get hasRatingProviders => utprRating != null || duprRating != null;

  UserEntity copyWith({
    String? id,
    String? email,
    String? phoneNumber,
    String? firstName,
    String? lastName,
    String? profileImageUrl,
    String? location,
    String? handedness,
    String? playStyle,
    DateTime? dateOfBirth,
    bool? isEmailVerified,
    bool? isPhoneVerified,
    bool? hasCompletedOnboarding,
    double? utprRating,
    double? duprRating,
    String? utprId,
    String? duprId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      location: location ?? this.location,
      handedness: handedness ?? this.handedness,
      playStyle: playStyle ?? this.playStyle,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
      hasCompletedOnboarding: hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      utprRating: utprRating ?? this.utprRating,
      duprRating: duprRating ?? this.duprRating,
      utprId: utprId ?? this.utprId,
      duprId: duprId ?? this.duprId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        phoneNumber,
        firstName,
        lastName,
        profileImageUrl,
        location,
        handedness,
        playStyle,
        dateOfBirth,
        isEmailVerified,
        isPhoneVerified,
        hasCompletedOnboarding,
        utprRating,
        duprRating,
        utprId,
        duprId,
        createdAt,
        updatedAt,
      ];
}

enum Handedness {
  left('Left'),
  right('Right'),
  ambidextrous('Ambidextrous');

  const Handedness(this.displayName);
  final String displayName;
}

enum PlayStyle {
  aggressive('Aggressive'),
  defensive('Defensive'),
  balanced('Balanced'),
  power('Power'),
  finesse('Finesse'),
  allCourt('All Court');

  const PlayStyle(this.displayName);
  final String displayName;
}