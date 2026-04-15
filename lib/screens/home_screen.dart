import 'package:e_commerce/providers/auth_provider.dart';
import 'package:e_commerce/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  

  @override
  Widget build(BuildContext context) {
    var authProvider = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Screen'),
        actions: [
          IconButton(onPressed: (){
                      authProvider.logOut();
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginScreen()));

          }, icon: Icon(Icons.logout)),
        ],
      ),
      body: Center(
        child: Text('Welcome to E-Commerce Application'),
      ),
    );
  }
}
