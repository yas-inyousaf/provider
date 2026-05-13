import 'dart:ffi';

import 'package:flutter/cupertino.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _controller = TextEditingController();
  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }
  void _login(){
    final name = _controller.text.trim();
    if()name.isEmpty
  }
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
