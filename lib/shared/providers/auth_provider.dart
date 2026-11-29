import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_data.dart';
import '../models/user_model.dart';

class AuthState {
  final bool isAuthenticated;
  final UserModel? user;
  final bool isLoading;
  final String? errorMessage;

  const AuthState({
    this.isAuthenticated = true,
    this.user = MockData.currentUser,
    this.isLoading = false,
    this.errorMessage,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    UserModel? user,
    bool? isLoading,
    String? errorMessage,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState();

  Future<bool> login(String usernameOrEmail, String password) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    await Future.delayed(const Duration(milliseconds: 600));

    if (usernameOrEmail.isEmpty || password.isEmpty) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Please enter both username/email and password.',
      );
      return false;
    }

    state = state.copyWith(
      isAuthenticated: true,
      user: MockData.currentUser,
      isLoading: false,
    );
    return true;
  }

  Future<bool> signup({
    required String fullName,
    required String username,
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    await Future.delayed(const Duration(milliseconds: 700));

    final newUser = UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      username: username,
      fullName: fullName,
      email: email,
      avatarLetter: username.isNotEmpty ? username[0].toUpperCase() : 'U',
      rating: 1200,
      globalRank: 'New Challenger',
      streak: 1,
      problemsSolved: 0,
      contestsParticipated: 0,
    );

    state = state.copyWith(
      isAuthenticated: true,
      user: newUser,
      isLoading: false,
    );
    return true;
  }

  void logout() {
    state = const AuthState(isAuthenticated: false, user: null);
  }

  void updateProfile(UserModel updatedUser) {
    state = state.copyWith(user: updatedUser);
  }

  bool checkUsernameAvailability(String username) {
    final reserved = ['admin', 'root', 'codemaster', 'system'];
    return !reserved.contains(username.toLowerCase().trim());
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
