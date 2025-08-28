// import 'package:animated_splash_screen/animated_splash_screen.dart';
// import 'package:flow_talk/colors.dart';
// import 'package:flow_talk/login_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:lottie/lottie.dart';
//
// class TrialSplashScreen extends StatelessWidget {
//   const TrialSplashScreen({super.key});
//
//   get splash => null;
//
//   @override
//   Widget build(BuildContext context) {
//     double screenHeight = MediaQuery.of(context).size.height;
//     double screenWidth = MediaQuery.of(context).size.width;
//     return AnimatedSplashScreen(
//         splash: Column(
//           children: [
//             SizedBox(
//               height: screenHeight,
//               child: Align(
//                 alignment: Alignment.bottomCenter,
//                 child: LottieBuilder.asset('assets/lottie/Animation - 1732514960141.json'),
//               ),
//             ),
//           ],
//         ),
//         nextScreen: const LoginScreen(),
//       splashIconSize: screenHeight,
//       duration: 90000,
//       backgroundColor: AppColors.bgColor,
//     );
//   }
// }
