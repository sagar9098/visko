import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController with GetxServiceMixin {
  final _auth = FirebaseAuth.instance;
  final _googleSignIn = GoogleSignIn.instance;
  Future<bool> signInWithGoogle() async {
    final pref = await SharedPreferences.getInstance();
    try {
      await _googleSignIn.initialize();
      final googleUser = await _googleSignIn.authenticate();

      final googleAuth = googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      final userCredential = await _auth.signInWithCredential(credential);
      final token = googleAuth.idToken;
      final uid = userCredential.user!.uid ?? "";
      await pref.setString("token", token!);
      await pref.setString("uid", uid);
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> signOut() async {
    final pref = await SharedPreferences.getInstance();
    try {
      await _googleSignIn.initialize();
      await _googleSignIn.signOut();
      await pref.remove("token");
      await pref.remove("uid");
      return true;
    } catch (e) {
      return false;
    }
  }
}
