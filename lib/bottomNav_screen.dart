

import 'package:flow_talk/colors.dart';
import 'package:flow_talk/homeScree.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class BottomNavigation extends StatefulWidget {
  final String? email;
  const BottomNavigation({
    super.key,
    required this.email
  });

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _currentIndex = 0;
  late List<Widget> _tabs;

 @override
  void initState() {
    super.initState();
    _tabs =[
      HomeScreen(email: widget.email!,),
      HomeScreen(email: widget.email!,),
    ];
  }
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.prColor,
      body: _tabs[_currentIndex],
      bottomNavigationBar: Container(
            margin: EdgeInsets.symmetric(
              vertical: screenHeight * 0.01,
              horizontal: screenWidth * 0.03,
            ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: AppColors.prColor3,
          ),
            child: GNav(
              gap: screenWidth * 0.02, // Adjust gap using screen width
              color: AppColors.bdText,
              activeColor: AppColors.bdText,
              tabBackgroundColor: Colors.pinkAccent.shade100,
              onTabChange: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              tabs: [
                GButton(
                  margin: EdgeInsets.only(left: screenWidth * 0.1),
                  icon: Icons.assignment,
                  text: 'Home',
                ),
                GButton(
                  margin: EdgeInsets.only(right: screenWidth * 0.1),
                  icon: Icons.more_horiz,
                  text: 'More',
                ),
              ],
            ),
      ),
    );
  }
}
