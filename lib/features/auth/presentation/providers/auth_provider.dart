import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pickleconnect/core/services/storage_service.dart';

import '../../domain/entities/user_entity.dart';

// Auth State
class AuthState {
  final UserEntity? user;
  final bool isLoading;
  final bool isAuthenticated;
  final bool hasCompletedOnboarding;
  final String? errorMessage;

  const AuthState({
    this.user,
    this.isLoading = false,
    this.isAuthenticated = false,
    this.hasCompletedOnboarding = false,
    this.errorMessage,
  });

  AuthState copyWith({
    UserEntity? user,
    bool? isLoading,
    bool? isAuthenticated,
    bool? hasCompletedOnboarding,
    String? errorMessage,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      hasCompletedOnboarding: hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

// Auth Provider
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState()) {
    _loadAuthState();
  }

  Future<void> _loadAuthState() async {
    state = state.copyWith(isLoading: true);
    
    try {
      final accessToken = await StorageService.getSecure(StorageService.accessTokenKey);
      final userId = StorageService.get(StorageService.userIdKey).toString();
      final hasCompletedOnboarding = StorageService.get(StorageService.onboardingCompletedKey, false);
      
      if (accessToken != null && userId != null) {
        // Load user data
        final user = await _loadUserData(userId);
        state = state.copyWith(
          user: user,
          isAuthenticated: true,
          hasCompletedOnboarding: hasCompletedOnboarding,
          isLoading: false,
        );
      } else {
        state = state.copyWith(
          isAuthenticated: false,
          isLoading: false,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isAuthenticated: false,
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<UserEntity?> _loadUserData(String userId) async {
    // Mock user data - in real app, fetch from API
    return const UserEntity(
      id: '1',
      email: 'demo@pickleconnect.com',
      firstName: 'Demo',
      lastName: 'User',
      isEmailVerified: true,
      isPhoneVerified: true,
      hasCompletedOnboarding: true,
      utprRating: 4.2,
      duprRating: 4.35,
      location: 'San Jose, CA',
      handedness: 'Right',
      playStyle: 'Aggressive',
    );
  }

  Future<bool> signInWithEmailAndPassword(String email, String password) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    
    try {
      // Mock authentication - replace with real API call
      await Future.delayed(const Duration(seconds: 1));
      
      if (email == 'demo@pickleconnect.com' && password == 'password') {
        // Store tokens
        await StorageService.setSecure(StorageService.accessTokenKey, 'mock_access_token');
        await StorageService.setSecure(StorageService.refreshTokenKey, 'mock_refresh_token');
        await StorageService.set(StorageService.userIdKey, '1');
        
        // Load user data
        final user = await _loadUserData('1');
        state = state.copyWith(
          user: user,
          isAuthenticated: true,
          hasCompletedOnboarding: true,//user?.hasCompletedOnboarding ?? false,
          isLoading: false,
        );
        
        return true;
      } else {
        state = state.copyWith(
          isLoading: false,
          errorMessage: 'Invalid email or password',
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  Future<bool> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    
    try {
      // Mock registration - replace with real API call
      await Future.delayed(const Duration(seconds: 1));
      
      // Create new user
      final user = UserEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        firstName: firstName,
        lastName: lastName,
        isEmailVerified: false,
        isPhoneVerified: false,
        hasCompletedOnboarding: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      state = state.copyWith(
        user: user,
        isAuthenticated: true,
        hasCompletedOnboarding: false,
        isLoading: false,
      );
      
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  Future<void> signOut() async {
    state = state.copyWith(isLoading: true);
    
    try {
      // Clear stored data
      await StorageService.clearAllSecure();
      await StorageService.clear();
      
      state = const AuthState();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> completeOnboarding() async {
    await StorageService.set(StorageService.onboardingCompletedKey, true);
    state = state.copyWith(hasCompletedOnboarding: true);
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  Future<void> updateProfile(UserEntity updatedUser) async {
    state = state.copyWith(user: updatedUser);
    // In real app, sync with backend
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

// Helper providers
final currentUserProvider = Provider<UserEntity?>((ref) {
  return ref.watch(authProvider).user;
});

final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).isAuthenticated;
});

final hasCompletedOnboardingProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).hasCompletedOnboarding;
});