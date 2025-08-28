import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flow_talk/login_screen.dart';
import 'package:flow_talk/snack_bar.dart';
import 'package:flow_talk/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../bottomNav_screen.dart';

class AuthenticationService{
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;


  // user signUp API
  Future<String> signUp({required String name,
    required String userName, required String email,
    required String password, required BuildContext context})async {
    showDialog(
        context: context,
        builder: (BuildContext context){
          return Center(
            child: Lottie.asset(
                "assets/lottie/Animation - circular.json",
                height: MediaQuery.of(context).size.height * 0.09,
                width: MediaQuery.of(context).size.width * 0.3
            ),
          );
        }
    );
    try{
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password
      );
      await _firestore.collection("users").doc(userCredential.user!.uid).set({
        'name' : name,
        'userName' : userName,
        'email' : email,
        'uid' : userCredential.user!.uid,
      });
      Navigator.of(context).pop();
      return "Successfully created";
    }on Exception catch(e){
      messagePrompt(context, 'Error');
      Navigator.of(context).pop();
      return "Something error";
    }
  }

  // user SignIn API
  Future<UserCredential?> signIn({required String email,
    required String password, required BuildContext context}) async{
    try{
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    }on Exception catch(e){
      print('Error');
      messagePrompt(context, 'Error');
      return null;
    }
  }

  void signOut(BuildContext context)async{
    _auth.signOut();
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginScreen()),
        (Route<dynamic> route) => false);
  }

  Widget checkLogin(BuildContext context){
     return StreamBuilder(
        stream: _auth.authStateChanges(),
        builder: (context, snapshot){
          if(snapshot.hasData){
            return BottomNavigation(email: snapshot.data!.email,);
          }else{
            return SplashScreen();
          }
        });
  }
}


