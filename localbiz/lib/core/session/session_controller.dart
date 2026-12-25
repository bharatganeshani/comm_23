import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/services/supabase_client.dart';
import '../../core/constants/app_constants.dart' as constants;
import '../../models/user_profile.dart';
import '../../features/auth/services/auth_service.dart';

class SessionController extends ChangeNotifier {
  final AuthService _authService = AuthService();
  StreamSubscription<AuthState>? _authSub;

  String? _userId;
  String? _role;
  UserProfile? _profile;
  bool _isLoading = false;

  SessionController();

  // For testing
  SessionController.forTesting({
    String? userId,
    String? role,
    UserProfile? profile,
    bool isLoading = false,
  }) {
    _userId = userId;
    _role = role;
    _profile = profile;
    _isLoading = isLoading;
  }

  String? get userId => _userId;
  String? get role => _role;
  UserProfile? get profile => _profile;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _userId != null;
  bool get isVendor => _role == constants.UserRole.vendor;
  bool get isCustomer => _role == constants.UserRole.customer;

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    final session = supabase.auth.currentSession;
    if (session != null) {
      await _loadProfile(session.user.id);
    } else {
      _isLoading = false;
      notifyListeners();
    }

    _authSub?.cancel();
    _authSub = supabase.auth.onAuthStateChange.listen((data) {
      final event = data.event;
      if (event == AuthChangeEvent.signedIn && data.session != null) {
        _loadProfile(data.session!.user.id);
      } else if (event == AuthChangeEvent.signedOut) {
        clear();
      } else if (event == AuthChangeEvent.tokenRefreshed && data.session != null) {
        if (_userId != data.session!.user.id) {
          _loadProfile(data.session!.user.id);
        }
      }
    });
  }

  Future<void> _loadProfile(String userId) async {
    try {
      final profile = await _authService.getCurrentProfile();
      if (profile != null) {
        _userId = profile.id;
        _role = profile.role.value;
        _profile = profile;
      }
    } catch (_) {
      _userId = userId;
      _role = null;
      _profile = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clear() {
    _userId = null;
    _role = null;
    _profile = null;
    _isLoading = false;
    notifyListeners();
  }

  void updateProfile(UserProfile profile) {
    _profile = profile;
    _userId = profile.id;
    _role = profile.role.value;
    notifyListeners();
  }

  @override
  void dispose() {
    _authSub?.cancel();
    super.dispose();
  }
}