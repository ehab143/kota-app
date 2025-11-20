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
import 'package:firebase_auth/firebase_auth.dart';

class RegisterViewBody extends StatefulWidget {
  RegisterViewBody({super.key});

  @override
  State<RegisterViewBody> createState() => _RegisterViewBodyState();
}

class _RegisterViewBodyState extends State<RegisterViewBody> {
  String? email, password;

  bool isLoading = false;

  GlobalKey<FormState> formkey = GlobalKey();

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
                      GoRouter.of(context).push(AppRouter.kLoginView);
                    },
                    text: 'Login',
                  ),
                  SizedBox(height: 32),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Register',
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
              key: formkey,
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
                  // CustomTextField(hintText: 'Phone '),
                  SizedBox(height: 61),

                  CustomButton(
                    onTap: () async {
                      FocusScope.of(context).unfocus();
                      if (formkey.currentState!.validate()) {
                        isLoading = true;
                        setState(() {});
                        try {
                          await registerUser();
                          showSnackBar(context, 'success');
                          GoRouter.of(context).push(AppRouter.kCreateMealView);
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'weak-password') {
                            showSnackBar(context, 'weak password');
                          } else if (e.code == 'email-already-in-use') {
                            showSnackBar(context, 'email already in use');
                          }
                        } catch (e) {
                          showSnackBar(context, 'An error occurred$e');
                        }
                        isLoading = false;
                        setState(() {});
                        return;
                      } else {}
                    },
                    text: 'Register',
                    textColor: Colors.white,
                    backGroundColor: Colors.black,
                    width: 320,
                    height: 55,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ],
              ),
            ),

            SizedBox(height: 260),
            Container(
              width: MediaQuery.of(context).size.width,
              height: 60,
              color: kPrimaryColor,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> registerUser() async {
    UserCredential userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email!, password: password!);
  }
}
