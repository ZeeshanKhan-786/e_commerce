import 'package:e_commerce/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';

class LoginScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    var obj = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Login Screen'),
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          obj.login();
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
        }, child: Text('Login Dommy')),
      ),
    );
  }
}
