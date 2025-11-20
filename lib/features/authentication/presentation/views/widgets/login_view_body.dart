import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:kota_app/constant.dart';
import 'package:kota_app/core/helper/snack_bar.dart';
import 'package:kota_app/core/utils/app_router.dart';
import 'package:kota_app/features/landing/presentation/views/widgets/custom_button.dart';
import 'package:kota_app/features/splash/presentation/views/widgets/custom_container_widget.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import 'custom_row_widget.dart';
import 'custom_text_field.dart';
import 'different_ways_to_sign_in.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  final GlobalKey<FormState> formKey = GlobalKey();
  String? email, password;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: SingleChildScrollView(
        child: Column(
          children: [
            CustomContainerWidget(
              width: MediaQuery.of(context).size.width,
              height: 250,
              color: kPrimaryColor,
              child: Column(
                children: [
                  CustomRowWidget(
                    onPressed: () {
                      GoRouter.of(context).push(AppRouter.kRegisterView);
                    },
                    text: 'Register',
                  ),
                  SizedBox(height: 32),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'LogIn',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 50),
            Form(
              key: formKey,
              child: Column(
                children: [
                  CustomTextFormField(
                    onChanged: (data) {
                      email = data;
                    },

                    hintText: 'Email',
                  ),
                  SizedBox(height: 24),
                  CustomTextFormField(
                    abscureText: true,
                    onChanged: (data) {
                      password = data;
                    },

                    hintText: 'Password',
                  ),
                  SizedBox(height: 24),

                  GestureDetector(
                    onTap: () {},

                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 20.0),
                        child: GestureDetector(
                          onTap: () {},
                          child: Text(
                            'Forgot Password',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  CustomButton(
                    onTap: () async {
                      FocusScope.of(context).unfocus();
                      if (formKey.currentState!.validate()) {
                        isLoading = true;
                        setState(() {});
                        try {
                          await signInUser();
                          showSnackBar(context, 'success');
                          GoRouter.of(context).push(AppRouter.kCreateMealView);
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'user-not-found') {
                            print('dsfassasasd');
                            showSnackBar(context, 'user not found');
                          } else if (e.code == 'wrong-password') {
                            showSnackBar(context, 'wrong password');
                          }
                        } catch (e) {
                          showSnackBar(context, 'An error occurred$e');
                        }
                        isLoading = false;
                        setState(() {});
                      } else {}
                    },
                    text: 'Login',
                    textColor: Colors.white,
                    backGroundColor: Colors.black,
                    width: 320,
                    height: 55,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  SizedBox(height: 50),
                  DifferentWaysToSignIn(
                    text: 'Sign In with Google',

                    image: Image.asset('assets/images/googleLogo.png'),
                  ),
                  SizedBox(height: 28),
                  DifferentWaysToSignIn(
                    text: 'Sign In with Facebook',

                    image: Image.asset('assets/images/FacebookLogo.png'),
                  ),
                  SizedBox(height: 40),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 60,
                    color: kPrimaryColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> signInUser() async {
    UserCredential userCredential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email!, password: password!);
  }
}
