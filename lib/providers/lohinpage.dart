import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginS extends StatefulWidget {
  const LoginS({super.key});

  @override
  State<LoginS> createState() => _LoginSState();
}

class _LoginSState extends State<LoginS> {
  final _controller = TextEditingController();
  @override
  void _login(){
    _controller.dispose();
    super.dispose();
  }
  void login(){
    final name = _controller.text.trim();
    if(name.isEmpty) return;
    context.read<AuthProvider>().login(name);
    Navigator.pop(context);
  }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Log In Now")),
      body: Padding(padding: EdgeInsets.all(24),child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
      ),),
    );
  }
}
