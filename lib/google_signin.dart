import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleSignInPage extends StatelessWidget {
  const GoogleSignInPage({super.key});

  Future<UserCredential> signInWithGoogle() async {
    // Configure Google Sign-In
    final GoogleSignIn googleSignIn = GoogleSignIn(scopes: ['email']);

    // Trigger sign in
    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

    if (googleUser == null) {
      throw Exception("Sign in aborted by user");
    }

    // Get auth details
    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

    // Create credential
    final credential = GoogleAuthProvider.credential(accessToken: googleAuth.accessToken, idToken: googleAuth.idToken);

    // Sign in with Firebase
    return await FirebaseAuth.instance.signInWithCredential(credential);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Google Sign In")),
      body: Center(
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
          icon: Image.asset("assets/google.png", height: 24), // Add a google logo in assets
          label: const Text("Sign in with Google", style: TextStyle(color: Colors.black)),
          onPressed: () async {
            try {
              await signInWithGoogle();
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
            }
          },
        ),
      ),
    );
  }
}
