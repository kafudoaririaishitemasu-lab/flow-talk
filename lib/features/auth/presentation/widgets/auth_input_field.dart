import 'package:flow_talk/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';

@immutable
class AuthInputField extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final bool isPassword;

  const AuthInputField({
    super.key,
    required this.hintText,
    required this.controller,
    this.isPassword = false, // Default value for non-password fields
  });

  @override
  State<AuthInputField> createState() => _AuthInputFieldState();
}

class _AuthInputFieldState extends State<AuthInputField> {
  bool _isPasswordVisible = false;

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  Widget _passwordButton(){
    return IconButton(
      onPressed: _togglePasswordVisibility,
      icon: Icon(
        _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
        color: AppPallete.blackColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: widget.isPassword && !_isPasswordVisible,
      // Obscure text for passwords
      decoration: InputDecoration(
        hintText: widget.hintText,
        suffixIcon: widget.isPassword
            ? _passwordButton()
            : null,
      ),
      validator: (value){
        if(value!.isEmpty){
          return "${widget.hintText} is missing";
        }else{
          return null;
        }
      },
    );
  }
}
