import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/constants/api_constants.dart';

class AuthService {
  final SupabaseClient _supabase;
  bool _isGoogleInitialized = false;

  AuthService(this._supabase);

  // Stream of auth changes
  Stream<AuthState> get authStateChanges => _supabase.auth.onAuthStateChange;

  // Get current user
  User? get currentUser => _supabase.auth.currentUser;

  // Sign in with Google
  Future<void> signInWithGoogle() async {
    try {
      if (kIsWeb || 
          defaultTargetPlatform == TargetPlatform.windows || 
          defaultTargetPlatform == TargetPlatform.macOS || 
          defaultTargetPlatform == TargetPlatform.linux) {
        await _supabase.auth.signInWithOAuth(OAuthProvider.google);
        return;
      }
      
      String? clientId;
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        clientId = ApiConstants.iosClientId;
      }
      if (!_isGoogleInitialized) {
        await GoogleSignIn.instance.initialize(
          clientId: clientId,
        );
        _isGoogleInitialized = true;
      }

      // Start the interactive sign-in flow
      final googleUser = await GoogleSignIn.instance.authenticate();
      
      final googleAuth = googleUser.authentication;
      
      // Explicitly request authorization for standard scopes to obtain access token in v7.x
      final List<String> scopes = [
        'https://www.googleapis.com/auth/userinfo.email',
        'https://www.googleapis.com/auth/userinfo.profile',
        'openid',
      ];
      final authorization = await googleUser.authorizationClient.authorizationForScopes(scopes);

      final accessToken = authorization?.accessToken;
      final idToken = googleAuth.idToken;

      if (idToken == null) {
        throw 'No ID Token found. Make sure Google Sign-In is configured correctly.';
      }

      // Authenticate with Supabase
      await _supabase.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: accessToken,
      );
    } catch (e) {
      if (kDebugMode) {
        print('Error signing in with Google: $e');
      }
      rethrow;
    }
  }

  // Sign in with Email and Password
  Future<AuthResponse> signInWithEmailPassword(String email, String password) async {
    try {
      return await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      if (kDebugMode) {
        print('Error signing in with email: $e');
      }
      rethrow;
    }
  }

  // Sign up with Email and Password
  Future<AuthResponse> signUpWithEmailPassword(String email, String password, {String role = 'user'}) async {
    try {
      return await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {'role': role},
      );
    } catch (e) {
      if (kDebugMode) {
        print('Error signing up: $e');
      }
      rethrow;
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      if (!kIsWeb && 
          (defaultTargetPlatform == TargetPlatform.android || 
           defaultTargetPlatform == TargetPlatform.iOS)) {
        await GoogleSignIn.instance.signOut();
      }
      await _supabase.auth.signOut();
    } catch (e) {
      if (kDebugMode) {
        print('Error signing out: $e');
      }
      rethrow;
    }
  }
}
