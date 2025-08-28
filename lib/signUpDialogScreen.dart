import 'package:flow_talk/Services/authentication_service.dart';
import 'package:flow_talk/bottomNav_screen.dart';
import 'package:flow_talk/colors.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SignupDialogScreen extends StatefulWidget {
   SignupDialogScreen({super.key});

  @override
  State<SignupDialogScreen> createState() => _SignupDialogScreenState();
}

class _SignupDialogScreenState extends State<SignupDialogScreen>{
  final Uri _urlFB = Uri.parse("https://www.facebook.com/login/");
  final Uri _urlGoogle = Uri.parse(
      "https://accounts.google.com/v3/signin/identifier?continue=https%3A%2F%2"
          "Faccounts.google.com%2F&followup=https%3A%2F%2Faccounts.google.com%2F&ifk"
          "v=Ab5oB3rLC82jZdK_Rn9ZIGx-Y0m6xw-E3pasF0vtI1ZmtvWmEVG1RQ82oqfe7teAXkQvmV7FiF0Ibw&passive"
          "=1209600&flowName=GlifWebSignIn&flowEntry=ServiceLogin&dsh=S287277681%3A1723466158471857&ddm=0");

  final _userNameController = TextEditingController();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _userPasswordController = TextEditingController();
  bool _isPasswordVisible = true;

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: AppColors.bgColor,
          child: Stack(
            children: [
            Container(
              margin: EdgeInsets.only(bottom: screenHeight * 0.41),
              height: screenHeight * 0.42,
              decoration: BoxDecoration(
                  color: Colors.pinkAccent.shade200,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  )),
            ),
      
            // signUp credential
            Container(
              margin: EdgeInsets.only(
                top: screenHeight * 0.1,
                left: screenWidth * 0.02,
                right: screenWidth * 0.02,
              ),
              height: screenHeight * 0.53,
              decoration: BoxDecoration(
                color: AppColors.prColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(right: screenWidth * 0.1),
                      child: Text(
                        'Get Started now',
                        style: TextStyle(
                            color: AppColors.bdText,
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.08),
                      ),
                    ),
                    const Text("Create Account On FlowTalk find your friend"),
                    // text Name
                    Padding(
                      padding: EdgeInsets.only(
                        right: screenWidth * 0.59,
                        bottom: screenHeight * 0.005,
                        top: screenHeight * 0.03,
                      ),
                      child: const Text(
                        'Name',
                        style: TextStyle(color: AppColors.ltText),
                      ),
                      //implement
                    ),

                    // textFormField for Name
                    Container(
                      padding: EdgeInsets.only(
                        left: screenWidth * 0.01,
                        right: screenWidth * 0.01,
                      ),
                      child: TextFormField(
                        keyboardType: TextInputType.text,
                        controller: _nameController,
                        autovalidateMode: AutovalidateMode.onUnfocus,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Name ';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: "Name",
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

                    // text userName
                    Padding(
                      padding: EdgeInsets.only(
                        right: screenWidth * 0.51,
                        bottom: screenHeight * 0.005,
                        top: screenHeight * 0.01,
                      ),
                      child: const Text(
                        'UserName',
                        style: TextStyle(color: AppColors.ltText),
                      ),
                      //implement
                    ),

                    // textFormField for userName
                    Container(
                      padding: EdgeInsets.only(
                        left: screenWidth * 0.01,
                        right: screenWidth * 0.01,
                      ),
                      child: TextFormField(
                        keyboardType: TextInputType.text,
                        controller: _userNameController,
                        autovalidateMode: AutovalidateMode.onUnfocus,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter username';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: "Username",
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
                    ), // text Name

                    // text email
                    Padding(
                      padding: EdgeInsets.only(
                        right: screenWidth * 0.59,
                        bottom: screenHeight * 0.005,
                        top: screenHeight * 0.01,
                      ),
                      child: const Text(
                        'E-mail',
                        style: TextStyle(color: AppColors.ltText),
                      ),
                      //implement
                    ),

                    // text field for E-mail
                    Container(
                      padding: EdgeInsets.only(
                        left: screenWidth * 0.01,
                        right: screenWidth * 0.01,
                      ),
                      child: TextFormField(
                        keyboardType: TextInputType.text,
                        controller: _emailController,
                        autovalidateMode: AutovalidateMode.onUnfocus,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter E-mail';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: "E-mail",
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
                          right: screenWidth * 0.51,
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
                        left: screenWidth * 0.01,
                        right: screenWidth * 0.01,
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
                  ],
                ),
              ),
            ),
      
              // signUp button
              Positioned(
                bottom: screenHeight * 0.12,
                left: screenWidth * 0.26,
                child: ElevatedButton(
                  onPressed: (){
                    if(_nameController.text.isEmpty ||
                        _userNameController.text.isEmpty ||
                        _emailController.text.isEmpty ||
                        _userPasswordController.text.isEmpty){
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please fill details')));
                    }else{
                      signUpUser(_nameController.text,
                          _userNameController.text, _emailController.text, _userPasswordController.text);

                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        vertical: 4, horizontal: 30),
                    backgroundColor: Colors.pinkAccent.shade200, // Outlined border
                    elevation: 7,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'SignUp',
                    style: TextStyle(
                        color: AppColors.prColor,
                        fontSize: screenWidth * 0.04,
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

              // google facebook
              Positioned(
                bottom: screenHeight * 0.03,
                left: screenWidth * 0.07,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // signup text
                    const Text('SignUp as :     ',style: TextStyle(color: AppColors.ltText),),

                    // google icon
                    IconButton(
                        icon: SizedBox(
                          width: screenWidth * 0.08,
                          child: Image.asset(
                              'assets/images/google.png'),
                        ),
                        onPressed: () {
                          launchUrl(_urlGoogle);
                        }
                    ),
                  SizedBox(width: screenWidth * 0.01),

                    // facebook icon
                    IconButton(
                      icon: Icon(
                        Icons.facebook, color: Colors.blue, size: screenWidth * 0.09,),
                      onPressed: () {
                        launchUrl(_urlFB);
                      },
                    ),
                  ],
                ),
              ),
      
          ],
        ),
      ),
    );
  }
  void signUpUser(String name, String userName, String email, String password) async{
    String response = await AuthenticationService().signUp(
        name: name,
        userName: userName,
        email: email,
        password: password,
        context: context
    );
    _nameController.clear();
    _userPasswordController.clear();
    _emailController.clear();
    _userPasswordController.clear();
    print(response);
    if(response == 'Successfully created'){
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
          builder: (context) => BottomNavigation(email: 'Signup email',)),
          (Route<dynamic> route) => false);
    }
  }
}
