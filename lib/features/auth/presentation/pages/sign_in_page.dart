import 'package:flow_talk/core/theme/app_pallete.dart';
import 'package:flow_talk/core/utils/screen_size.dart';
import 'package:flow_talk/features/auth/presentation/widgets/auth_gradient_button.dart';
import 'package:flow_talk/features/auth/presentation/widgets/auth_input_field.dart';
import 'package:flow_talk/features/auth/presentation/widgets/text_widget.dart';
import 'package:flutter/material.dart';

import '../../../../core/common/navigations/navigate.dart';
import '../../../../signUpDialogScreen.dart';

class SignInPage extends StatelessWidget {
  SignInPage({super.key});

  final _formKey = GlobalKey<FormState>();
  final userNameController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppPallete.pinkColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
             Container(
              padding: EdgeInsets.only(
                right: screenWidth(context) * 0.3,
                top: screenHeight(context) * 0.15,
              ),
              height: screenHeight(context) * 0.3,
              width: screenWidth(context),
              child: Column(
                children: [
                  // text Login to your
                  Padding(
                    padding: EdgeInsets.only(
                        right: screenWidth(context) * 0.16
                    ),
                    child: Text(
                      'Login to your',
                      style: TextStyle(
                          color: AppPallete.whiteColor,
                          fontSize: screenWidth(context) * 0.08,
                          fontWeight: FontWeight.bold),
                    ),
                  ),

                  // text Account
                  Padding(
                    padding: EdgeInsets.only(
                      right: screenWidth(context) * 0.32,
                    ),
                    child: Text('Account',
                        style: TextStyle(
                            color: AppPallete.whiteColor,
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth(context) * 0.08,
                            letterSpacing: 1.5,
                            height: 0
                        )),
                  ),

                  // text Welcome Text
                  Padding(
                    padding: EdgeInsets.only(
                        right: screenWidth(context) * 0.04
                    ),
                    child: Text(
                      "Welcome Back! Let's Get You Started ",
                      style: TextStyle(
                          color: AppPallete.whiteColor,
                          height: 2,
                          fontSize: screenWidth(context) * 0.035
                      ),
                    ),
                  ),
                ],
              ),
            ),
             Container(
              padding: EdgeInsets.only(
                top: screenHeight(context) * 0.07,
                left: screenWidth(context) * 0.03,
                right: screenWidth(context) * 0.03,
              ),
              height: screenHeight(context) * 0.7,
              width: screenWidth(context),
              // box decoration
              decoration: const BoxDecoration(
                  color: AppPallete.whiteColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35),
                    topRight: Radius.circular(35),
                  )
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // text username or Email
                    const TextWidget(text: 'Username or E-mail',left: true,),
                    AuthInputField(hintText: 'Username or E-mail', controller: userNameController),
                    const TextWidget(text: 'Password',left: true,),
                    AuthInputField(hintText: 'Password', controller: passwordController,isPassword: true,),
                    SizedBox(height: screenHeight(context) * 0.02,),
                    AuthGradientButton(text: 'Login', onPressed: (){},),

                    GestureDetector(
                      onTap: (){
                        showDialogScreen(context, SignupDialogScreen());
                      },
                      child: RichText(
                          text: TextSpan(
                              text: "Don't Have an Account? ",
                              style: Theme.of(context).textTheme.titleMedium,
                              children: [
                                TextSpan(
                                  text: 'Sign Up',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppPallete.gradient2,
                                  ),
                                )
                              ])),
                    ),

                    //todo from here

                    Container(
                      padding: EdgeInsets.only(
                          top: screenHeight(context) * 0.02
                      ),
                      width: screenWidth(context) * 0.54,
                      child: Row(
                        children: [
                          const Text(
                            "Don't Have an Account?",
                          ),
                          TextButton(
                            onPressed: (){
                              showDialog(
                                  context: context,
                                  builder: (BuildContext context){
                                    return SignupDialogScreen();
                                  }
                              );
                            },
                            child: const Text(
                              'SignUp',
                              style: TextStyle(
                                  color: Colors.blue
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // or text and line
                    Padding(
                      padding: EdgeInsets.only(
                          top: screenHeight(context) * 0.0,
                          right: screenWidth(context) * 0.1,
                          left: screenWidth(context) * 0.1,
                          bottom: screenHeight(context) * 0.02
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: screenWidth(context) * 0.32,
                            height: 1,
                            color: Colors.grey,
                          ),
                          Text(
                            'or',
                            style: TextStyle(
                                color: AppPallete.lightBlack,
                                fontSize: screenWidth(context) * 0.05),
                          ),
                          Container(
                            width: screenWidth(context) * 0.32,
                            height: 1,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),

                    // google signIn button
                    Padding(
                      padding: EdgeInsets.only(
                        left: screenWidth(context) * 0.06,
                        right: screenWidth(context) * 0.06,
                      ),
                      child: ElevatedButton(
                          onPressed: (){},
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.grey,
                            backgroundColor: AppPallete.whiteColor,
                            side: const BorderSide(
                                width: 0.3,
                                color: Colors.grey
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                  icon: SizedBox(
                                    width: screenWidth(context) * 0.06,
                                    child: Image.asset(
                                        'assets/images/google.png'),
                                  ),
                                  onPressed: () {
                                    // launchUrl(_urlGoogle);
                                  }
                              ),
                              Text(
                                'Continue With google',
                                style: TextStyle(
                                    color: AppPallete.darkGray,
                                    fontSize: screenWidth(context) * 0.04
                                ),
                              )
                            ],
                          )
                      ),
                    ),

                    // facebook signIn button
                    Padding(
                      padding: EdgeInsets.only(
                          left: screenWidth(context) * 0.06,
                          right: screenWidth(context) * 0.06,
                          top: screenHeight(context) * 0.01
                      ),
                      child: ElevatedButton(
                          onPressed: (){},
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.grey,
                            backgroundColor: AppPallete.whiteColor,
                            side: const BorderSide(
                                width: 0.3,
                                color: Colors.grey
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.facebook, color: Colors.blue, size: screenWidth(context) * 0.08,),
                                onPressed: () {
                                  //launchUrl(_urlFB);
                                },
                              ),
                              Text(
                                'Continue With Facebook',
                                style: TextStyle(
                                    color: AppPallete.darkGray,
                                    fontSize: screenWidth(context) * 0.04
                                ),
                              )
                            ],
                          )
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
