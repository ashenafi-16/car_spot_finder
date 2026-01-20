import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Authentication service for Firebase Auth
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  // Use the web client ID (client_type: 3) from google-services.json
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
    serverClientId:
        '916186544360-be39pgee938q6mse7ppuvabv7o1bt2jq.apps.googleusercontent.com',
  );
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get current user
  User? get currentUser => _auth.currentUser;

  /// Stream of auth state changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<UserCredential> signUpWithEmail({
    required String email,
    required String password,
    required String name,
  }) async {
    // Create user with email and password
    final UserCredential credential = await _auth
        .createUserWithEmailAndPassword(email: email, password: password);

    // Update display name
    await credential.user?.updateDisplayName(name);

    // Create user document in Firestore
    await _createUserDocument(
      uid: credential.user!.uid,
      name: name,
      email: email,
    );

    return credential;
  }

  /// Sign in with email and password
  Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  /// Sign in with Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      print('DEBUG: Starting Google Sign-In...');

      // Trigger the Google Sign In flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      print('DEBUG: googleUser = $googleUser');

      if (googleUser == null) {
        // User cancelled the sign-in
        print('DEBUG: User cancelled sign-in');
        return null;
      }

      print('DEBUG: Getting authentication...');

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      print('DEBUG: accessToken = ${googleAuth.accessToken != null}');
      print('DEBUG: idToken = ${googleAuth.idToken != null}');

      // Create a new credential
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      print('DEBUG: Signing in to Firebase...');

      // Sign in to Firebase with the credential
      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );

      print(
        'DEBUG: Firebase sign-in successful! User: ${userCredential.user?.email}',
      );

      // Check if user document exists, create if not
      final userDoc = await _firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .get();
      if (!userDoc.exists) {
        await _createUserDocument(
          uid: userCredential.user!.uid,
          name: userCredential.user!.displayName ?? 'User',
          email: userCredential.user!.email ?? '',
          photoUrl: userCredential.user!.photoURL,
        );
      }

      return userCredential;
    } catch (e, stackTrace) {
      print('DEBUG: Error in signInWithGoogle: $e');
      print('DEBUG: Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Sign out
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  /// Send password reset email
  Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  /// Create user document in Firestore
  Future<void> _createUserDocument({
    required String uid,
    required String name,
    required String email,
    String? photoUrl,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'name': name,
      'email': email,
      'phone': null,
      'location': null,
      'photoUrl': photoUrl,
      'memberSince': Timestamp.now(),
      'favoriteParkingIds': [],
    });
  }

  /// Get error message from FirebaseAuthException
  String getErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'This email is already registered. Please sign in.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'weak-password':
        return 'Password should be at least 6 characters.';
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      default:
        return 'An error occurred. Please try again.';
    }
  }
}
