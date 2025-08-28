import 'package:flutter/material.dart';

void pushNavigateTo(BuildContext context, Widget page) {
  Navigator.push(context, MaterialPageRoute(builder: (context) => page));
}

void pushAndRemoveNavigateTo(BuildContext context, Widget page) {
  Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => page),
      (Route<dynamic> route) => false);
}

void pop(BuildContext context) {
  Navigator.pop(context);
}

void showDialogScreen(BuildContext context, Widget page){
  showDialog(
      context: context,
      builder: (BuildContext context){
        return page;
      }
  );
}
