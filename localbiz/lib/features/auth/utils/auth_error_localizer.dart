import '../../../l10n/app_localizations.dart';

String localizeAuthError(String? code, AppLocalizations l10n) => switch (code) {
  'Sign in failed. Please try again.' => l10n.authSignInFailure,
  'Unable to sign in. Check your internet connection.' => l10n.authNetworkFailure,
  'Registration failed. Please try again.' => l10n.authRegisterFailure,
  'Registration failed. Check your connection and try again.' =>
    l10n.authRegisterNetworkFailure,
  'Could not send reset email. Please try again.' => l10n.authResetFailure,
  'Could not sign out. Please try again.' => l10n.authSignOutFailure,
  'Incorrect email or password.' => l10n.authIncorrectCredentials,
  'Please verify your email address before signing in.' =>
    l10n.authVerifyBeforeSignIn,
  'An account with this email already exists.' => l10n.authAccountExists,
  'Too many attempts. Please wait a moment and try again.' =>
    l10n.authTooManyAttempts,
  'authSignInFailure' => l10n.authSignInFailure,
  'authNetworkFailure' => l10n.authNetworkFailure,
  'authRegisterFailure' => l10n.authRegisterFailure,
  'authRegisterNetworkFailure' => l10n.authRegisterNetworkFailure,
  'authResetFailure' => l10n.authResetFailure,
  'authSignOutFailure' => l10n.authSignOutFailure,
  'authIncorrectCredentials' => l10n.authIncorrectCredentials,
  'authVerifyBeforeSignIn' => l10n.authVerifyBeforeSignIn,
  'authAccountExists' => l10n.authAccountExists,
  'authTooManyAttempts' => l10n.authTooManyAttempts,
  _ => l10n.authUnknownFailure,
};
