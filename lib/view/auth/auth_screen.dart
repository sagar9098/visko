import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visko/controller/auth_controller.dart';
import 'package:visko/helper/images.dart';
import 'package:visko/view/product/product.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: InkWell(
          onTap: () {
            AuthController controller = Get.put(AuthController());
            controller.signInWithGoogle().then((value) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProductScreen()),
              );
            });
          },
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey,
                  blurRadius: 1,
                  blurStyle: BlurStyle.outer,
                ),
              ],
            ),
            child: Image.asset(Images.google, height: 50),
          ),
        ),
      ),
    );
  }
}
