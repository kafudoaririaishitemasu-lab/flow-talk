import 'package:flow_talk/Services/authentication_service.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  final String? email;
  const HomeScreen({
    super.key,
    required this.email,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Center(
            child: ElevatedButton(
                onPressed: (){
                  AuthenticationService().signOut(context);
                },
                child: const Text('Log out'),
            ),
          ),
          Container(
            alignment: Alignment.bottomCenter,
            child: Text(widget.email!),
          )
        ],
      ),
    );
  }
}
