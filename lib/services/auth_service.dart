import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Stores the last user-friendly error message.
  String _lastError = '';
  String get lastError => _lastError;

  /// Returns the currently logged-in user, or null if not signed in.
  User? get currentUser => _auth.currentUser;

  /// Stream of auth state changes (login / logout events).
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Creates a new user with email and password.
  /// Returns [UserCredential] on success, or null on failure.
  /// Check [lastError] for a user-friendly error message on failure.
  Future<UserCredential?> signUp(String email, String password) async {
    try {
      _lastError = '';
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential;
    } on FirebaseAuthException catch (e) {
      _lastError = _mapAuthError(e.code);
      return null;
    } catch (e) {
      _lastError = 'Something went wrong. Please try again.';
      return null;
    }
  }

  /// Signs in an existing user with email and password.
  /// Returns [UserCredential] on success, or null on failure.
  /// Check [lastError] for a user-friendly error message on failure.
  Future<UserCredential?> signIn(String email, String password) async {
    try {
      _lastError = '';
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential;
    } on FirebaseAuthException catch (e) {
      _lastError = _mapAuthError(e.code);
      return null;
    } catch (e) {
      _lastError = 'Something went wrong. Please try again.';
      return null;
    }
  }

  /// Signs out the current user.
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      // Silent fail — user will see they're still logged in
    }
  }

  /// Maps Firebase Auth error codes to user-friendly messages.
  String _mapAuthError(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No account found with this email address.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'email-already-in-use':
        return 'An account with this email already exists.';
      case 'weak-password':
        return 'Password is too weak. Use at least 6 characters.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'user-disabled':
        return 'This account has been disabled. Contact support.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait and try again.';
      case 'invalid-credential':
        return 'Invalid email or password. Please check and try again.';
      default:
        return 'Authentication failed. Please try again.';
    }
  }
}
