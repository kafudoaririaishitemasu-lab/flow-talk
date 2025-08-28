import 'package:firebase_auth/firebase_auth.dart';
import 'package:flow_talk/Services/authentication_service.dart';
import 'package:flow_talk/colors.dart';
import 'package:flow_talk/signUpDialogScreen.dart';
import 'package:flow_talk/snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'bottomNav_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final Uri _urlFB = Uri.parse("https://www.facebook.com/login/");
  final Uri _urlGoogle = Uri.parse(
      "https://accounts.google.com/v3/signin/identifier?continue"
          "=https%3A%2F%2Faccounts.google.com%2F&followup="
          "https%3A%2F%2Faccounts.google.com%2F&ifkv=Ab5oB3rLC82jZdK_"
          "Rn9ZIGx-Y0m6xw-E3pasF0vtI1ZmtvWmEVG1RQ82oqfe7teAXkQvmV7FiF0I"
          "bw&passive=1209600&flowName=GlifWebSignIn&flowEntry=Service"
          "Login&dsh=S287277681%3A1723466158471857&ddm=0");

  final _userNameOrEmailController = TextEditingController();
  final _userPasswordController = TextEditingController();
  String pattern = r'(^(?:[+0]9)?[0-9]{10,12}$)';
  bool _isPasswordVisible = true;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.prColor3,
      body: SingleChildScrollView(
        child: Column(
            children: [
              Container(
                padding: EdgeInsets.only(
                    right: screenWidth * 0.3,
                    top: screenHeight * 0.15,
                ),
              height: screenHeight * 0.3,
              width: screenWidth,
              child: Column(
                children: [

                  // text Login to your
                  Padding(
                    padding: EdgeInsets.only(
                        right: screenWidth * 0.16
                    ),
                    child: Text(
                      'Login to your',
                      style: TextStyle(
                          color: AppColors.prColor,
                          fontSize: screenWidth * 0.08,
                          fontWeight: FontWeight.bold),
                    ),
                  ),

                  // text Account
                  Padding(
                    padding: EdgeInsets.only(
                        right: screenWidth * 0.32,
                    ),
                    child: Text('Account',
                        style: TextStyle(
                          color: AppColors.prColor,
                          fontWeight: FontWeight.bold,
                          fontSize: screenWidth * 0.08,
                          letterSpacing: 1.5,
                          height: 0
                        )),
                  ),

                  // text Welcome Text
                  Padding(
                    padding: EdgeInsets.only(
                       right: screenWidth * 0.04
                    ),
                    child: Text(
                        "Welcome Back! Let's Get You Started ",
                      style: TextStyle(
                        color: AppColors.prColor,
                        height: 2,
                        fontSize: screenWidth * 0.035
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // signIn credentials
            Container(
              padding: EdgeInsets.only(
                top: screenHeight * 0.07,
              ),
              height: screenHeight * 0.7,
              width: screenWidth,

              // box decoration
              decoration: const BoxDecoration(
                  color: AppColors.prColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35),
                    topRight: Radius.circular(35),
                  )
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // text username or Email
                    Padding(
                      padding: EdgeInsets.only(
                          right: screenWidth * 0.6,
                          bottom: screenHeight * 0.005),
                      child: const Text(
                        'Username or E-mail',
                        style: TextStyle(color: AppColors.ltText),
                      ),
                      //implement
                    ),

                    // text field for username or phoneNumber
                    Container(
                      padding: EdgeInsets.only(
                        left: screenWidth * 0.06,
                        right: screenWidth * 0.06,
                      ),
                      height: screenHeight * 0.08,
                      child: TextFormField(
                        keyboardType: TextInputType.text,
                        controller: _userNameOrEmailController,
                        autovalidateMode: AutovalidateMode.onUnfocus,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter username or phone';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: "Username or E-mail",
                          hintStyle: const TextStyle(color: AppColors.ltText),
                          fillColor: AppColors.prColor,
                          // Colors.blue.shade300 this color for text field
                          filled: true,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: const BorderSide(
                              color: Colors.grey,
                              // Border color when not focused
                              width: 0.5,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                                width: 1.0,
                              )),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                              borderSide: const BorderSide(
                                color: Colors.red,
                                width: 1.0,
                              )),
                          focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                              borderSide: const BorderSide(
                                color: Colors.red,
                                width: 1.0,
                              )),
                        ),
                      ),
                    ),

                    // text password
                    Padding(
                      padding: EdgeInsets.only(
                          right: screenWidth * 0.74,
                          top: screenHeight * 0.01,
                          bottom: screenHeight * 0.005),
                      child: const Text(
                        'Password',
                        style: TextStyle(color: AppColors.ltText),
                      ),
                      //implement
                    ),

                    // text field for password
                    Container(
                      padding: EdgeInsets.only(
                        left: screenWidth * 0.06,
                        right: screenWidth * 0.06,
                      ),
                      height: screenHeight * 0.08,
                      child: TextFormField(
                        keyboardType: TextInputType.text,
                        controller: _userPasswordController,
                        autovalidateMode: AutovalidateMode.onUnfocus,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter password';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: "Password",
                          hintStyle: const TextStyle(color: AppColors.ltText),
                          // implement hint text
                          fillColor: AppColors.prColor,
                          filled: true,
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _isPasswordVisible = !_isPasswordVisible;
                              });
                            },
                            icon: _isPasswordVisible
                                ? const Icon(Icons.visibility_off,
                                    color: AppColors.ltText)
                                : const Icon(Icons.remove_red_eye_rounded,
                                    color: AppColors.ltText),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: const BorderSide(
                              color: Colors.grey,
                              // Border color when not focused
                              width: 0.5,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                              borderSide: const BorderSide(
                                color: Colors.grey,
                                width: 1.0,
                              )),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                              borderSide: const BorderSide(
                                color: Colors.red,
                                width: 1.0,
                              )),
                          focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                              borderSide: const BorderSide(
                                color: Colors.red,
                                width: 1.0,
                              )),
                        ),
                        obscureText: _isPasswordVisible,
                      ),
                    ),

                    // login button
                    Padding(
                      padding: EdgeInsets.only(top: screenHeight * 0.03),
                      child: ElevatedButton(
                        onPressed: (){
                          if(_userPasswordController.text.isEmpty || _userNameOrEmailController.text.isEmpty){
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Please enter Details")));
                          }else{
                            _signIn(_userNameOrEmailController.text, _userPasswordController.text);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              vertical: 6, horizontal: 50),
                          backgroundColor: Colors.pinkAccent.shade200, // Outlined border
                          elevation: 7,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          'Login',
                          style: TextStyle(
                              color: AppColors.prColor,
                              fontSize: screenWidth * 0.06,
                              fontWeight: FontWeight.bold,
                              shadows: const [
                                Shadow(
                                  color: AppColors.ltText,
                                  offset: Offset(1.5, 2),
                                  blurRadius: 1,
                                )
                              ]

                          ),
                        ),
                      ),
                    ),

                    // signUp Dialog
                    Container(
                        padding: EdgeInsets.only(
                          top: screenHeight * 0.02
                        ),
                        width: screenWidth * 0.54,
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
                        top: screenHeight * 0.0,
                        right: screenWidth * 0.1,
                        left: screenWidth * 0.1,
                        bottom: screenHeight * 0.02
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: screenWidth * 0.36,
                            height: 1,
                            color: Colors.grey,
                          ),
                          Text(
                            'or',
                            style: TextStyle(
                                color: AppColors.ltText,
                                fontSize: screenWidth * 0.05),
                          ),
                          Container(
                            width: screenWidth * 0.36,
                            height: 1,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),

                    // google signIn button
                    Padding(
                      padding: EdgeInsets.only(
                          left: screenWidth * 0.06,
                          right: screenWidth * 0.06,
                      ),
                      child: ElevatedButton(
                          onPressed: (){},
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.grey,
                            backgroundColor: AppColors.prColor,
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
                                    width: screenWidth * 0.06,
                                    child: Image.asset(
                                        'assets/images/google.png'),
                                  ),
                                  onPressed: () {
                                    launchUrl(_urlGoogle);
                                  }
                              ),
                              Text(
                                  'Continue With google',
                                style: TextStyle(
                                  color: AppColors.darkGray,
                                  fontSize: screenWidth * 0.04
                                ),
                              )
                            ],
                          )
                      ),
                    ),

                    // facebook signIn button
                    Padding(
                      padding: EdgeInsets.only(
                        left: screenWidth * 0.06,
                        right: screenWidth * 0.06,
                        top: screenHeight * 0.01
                      ),
                      child: ElevatedButton(
                          onPressed: (){},
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.grey,
                            backgroundColor: AppColors.prColor,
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
                                  Icons.facebook, color: Colors.blue, size: screenWidth * 0.08,),
                                onPressed: () {
                                  launchUrl(_urlFB);
                                },
                              ),
                              Text(
                                'Continue With Facebook',
                                style: TextStyle(
                                    color: AppColors.darkGray,
                                    fontSize: screenWidth * 0.04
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
  void _signIn(String email, String password) async{
    UserCredential? userCredential = await AuthenticationService().signIn(
        email: email, password: password, context: context);
    if(userCredential != null){
      messagePrompt(context, userCredential.user!.uid);
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
          builder: (context) => BottomNavigation(email: userCredential.user!.email,)),
          (Route<dynamic> route) => false);
    }else{
      messagePrompt(context, "not found");
    }
  }



}
