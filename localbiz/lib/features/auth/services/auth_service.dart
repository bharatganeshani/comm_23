import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/supabase_client.dart';
import '../../../models/user_profile.dart';

class AuthFailure implements Exception {
  const AuthFailure(this.message);
  final String message;

  @override
  String toString() => message;
}

class SignUpResult {
  const SignUpResult({
    required this.requiresEmailVerification,
    this.profile,
  });

  final bool requiresEmailVerification;
  final UserProfile? profile;
}

class AuthService {
  User? get currentUser => supabase.auth.currentUser;
  Session? get currentSession => supabase.auth.currentSession;
  Stream<AuthState> get onAuthStateChange => supabase.auth.onAuthStateChange;

  Future<UserProfile> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabase.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );
      final user = response.user;
      if (user == null) {
        throw const AuthFailure('Sign in failed. Please try again.');
      }
      return await _fetchOrCreateProfile(user);
    } on AuthException catch (e) {
      throw AuthFailure(_friendlyAuthMessage(e));
    } on PostgrestException catch (e) {
      throw AuthFailure(e.message);
    } catch (e) {
      if (e is AuthFailure) rethrow;
      throw const AuthFailure('Unable to sign in. Check your internet connection.');
    }
  }

  Future<SignUpResult> signUp({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required UserRole role,
  }) async {
    try {
      final response = await supabase.auth.signUp(
        email: email.trim(),
        password: password,
        emailRedirectTo: kIsWeb ? Uri.base.origin : null,
        data: {
          'full_name': fullName.trim(),
          'phone': phone.trim(),
          'role': role.value,
        },
      );

      final user = response.user;
      if (user == null) {
        throw const AuthFailure('Registration failed. Please try again.');
      }

      // If email verification is enabled, Supabase returns session == null.
      // The DB trigger handle_new_user() already creates the profiles row.
      if (response.session == null) {
        return const SignUpResult(requiresEmailVerification: true);
      }

      final profile = await _ensureProfileOnSignUp(
        user: user,
        fullName: fullName.trim(),
        email: email.trim(),
        phone: phone.trim(),
        role: role,
      );
      return SignUpResult(
        requiresEmailVerification: false,
        profile: profile,
      );
    } on AuthException catch (e) {
      throw AuthFailure(_friendlyAuthMessage(e));
    } on PostgrestException catch (e) {
      throw AuthFailure(e.message);
    } catch (e) {
      if (e is AuthFailure) rethrow;
      throw const AuthFailure('Registration failed. Check your connection and try again.');
    }
  }

  Future<void> sendPasswordReset(String email) async {
    try {
      await supabase.auth.resetPasswordForEmail(email.trim());
    } on AuthException catch (e) {
      throw AuthFailure(_friendlyAuthMessage(e));
    } catch (_) {
      throw const AuthFailure('Could not send reset email. Please try again.');
    }
  }

  Future<void> signOut() async {
    try {
      await supabase.auth.signOut();
    } catch (_) {
      throw const AuthFailure('Could not sign out. Please try again.');
    }
  }

  Future<UserProfile?> getCurrentProfile() async {
    final user = supabase.auth.currentUser;
    if (user == null) return null;
    try {
      return await _fetchOrCreateProfile(user);
    } catch (_) {
      return null;
    }
  }

  Future<UserProfile> _fetchOrCreateProfile(User user) async {
    final existing = await supabase
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();

    if (existing != null) {
      return UserProfile.fromMap(existing);
    }

    final meta = user.userMetadata ?? const <String, dynamic>{};
    final role = UserRole.fromString(meta['role'] as String?);
    final payload = {
      'id': user.id,
      'full_name': (meta['full_name'] as String?) ?? '',
      'email': user.email ?? '',
      'phone': (meta['phone'] as String?) ?? '',
      'role': role.value,
    };

    final inserted = await supabase
        .from('profiles')
        .upsert(payload, onConflict: 'id')
        .select()
        .single();

    return UserProfile.fromMap(inserted);
  }

  Future<UserProfile> _ensureProfileOnSignUp({
    required User user,
    required String fullName,
    required String email,
    required String phone,
    required UserRole role,
  }) async {
    final existing = await supabase
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();

    if (existing != null) {
      return UserProfile.fromMap(existing);
    }

    final inserted = await supabase
        .from('profiles')
        .upsert(
          {
            'id': user.id,
            'full_name': fullName,
            'email': email,
            'phone': phone,
            'role': role.value,
          },
          onConflict: 'id',
        )
        .select()
        .single();

    return UserProfile.fromMap(inserted);
  }

  String _friendlyAuthMessage(AuthException e) {
    final msg = e.message.toLowerCase();
    if (msg.contains('invalid login credentials')) {
      return 'Incorrect email or password.';
    }
    if (msg.contains('email not confirmed')) {
      return 'Please verify your email address before signing in.';
    }
    if (msg.contains('user already registered')) {
      return 'An account with this email already exists.';
    }
    if (msg.contains('rate limit')) {
      return 'Too many attempts. Please wait a moment and try again.';
    }
    return e.message;
  }
}

