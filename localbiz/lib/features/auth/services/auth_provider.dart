import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../models/user_profile.dart';
import 'auth_service.dart';

enum AuthStatus {
  initializing,
  unauthenticated,
  authenticated,
}

class AuthProvider extends ChangeNotifier {
  AuthProvider({AuthService? authService})
      : _authService = authService ?? AuthService() {
    _init();
  }

  final AuthService _authService;
  StreamSubscription<AuthState>? _authSub;

  AuthStatus _status = AuthStatus.initializing;
  UserProfile? _profile;
  bool _isBusy = false;
  String? _errorMessage;

  AuthStatus get status => _status;
  UserProfile? get profile => _profile;
  bool get isBusy => _isBusy;
  String? get errorMessage => _errorMessage;

  Future<void> _init() async {
    await _restoreSession();
    _authSub = _authService.onAuthStateChange.listen((data) async {
      final event = data.event;
      if (event == AuthChangeEvent.signedOut) {
        _profile = null;
        _status = AuthStatus.unauthenticated;
        notifyListeners();
      } else if (event == AuthChangeEvent.signedIn) {
        if (data.session != null && _profile == null) {
          final loaded = await _authService.getCurrentProfile();
          if (loaded != null) {
            _profile = loaded;
            _status = AuthStatus.authenticated;
            notifyListeners();
          }
        }
      } else if (event == AuthChangeEvent.tokenRefreshed) {
        // Only reload profile if user actually changed (different user ID)
        if (data.session != null) {
          final currentUserId = data.session!.user.id;
          if (_profile?.id != currentUserId) {
            final loaded = await _authService.getCurrentProfile();
            if (loaded != null) {
              _profile = loaded;
              _status = AuthStatus.authenticated;
              notifyListeners();
            }
          }
        }
      }
    });
  }

  Future<void> _restoreSession() async {
    final session = _authService.currentSession;
    if (session == null) {
      _status = AuthStatus.unauthenticated;
      notifyListeners();
      return;
    }

    final loaded = await _authService.getCurrentProfile();
    if (loaded != null) {
      _profile = loaded;
      _status = AuthStatus.authenticated;
    } else {
      _profile = null;
      _status = AuthStatus.unauthenticated;
    }
    notifyListeners();
  }

  void clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
      notifyListeners();
    }
  }

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    _isBusy = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _profile = await _authService.signIn(email: email, password: password);
      _status = AuthStatus.authenticated;
      _isBusy = false;
      notifyListeners();
      return true;
    } on AuthFailure catch (e) {
      _errorMessage = e.message;
      _isBusy = false;
      notifyListeners();
      return false;
    }
  }

  Future<SignUpResult?> signUp({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required UserRole role,
  }) async {
    _isBusy = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _authService.signUp(
        fullName: fullName,
        email: email,
        phone: phone,
        password: password,
        role: role,
      );

      if (!result.requiresEmailVerification && result.profile != null) {
        _profile = result.profile;
        _status = AuthStatus.authenticated;
      }

      _isBusy = false;
      notifyListeners();
      return result;
    } on AuthFailure catch (e) {
      _errorMessage = e.message;
      _isBusy = false;
      notifyListeners();
      return null;
    }
  }

  Future<bool> sendPasswordReset(String email) async {
    _isBusy = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authService.sendPasswordReset(email);
      _isBusy = false;
      notifyListeners();
      return true;
    } on AuthFailure catch (e) {
      _errorMessage = e.message;
      _isBusy = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> signOut() async {
    _isBusy = true;
    notifyListeners();
    try {
      await _authService.signOut();
      _profile = null;
      _status = AuthStatus.unauthenticated;
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _authSub?.cancel();
    super.dispose();
  }
}
