import 'package:flutter/cupertino.dart';

class AuthProvider extends ChangeNotifier{
bool isLoggedIn = false;

void login(){
  isLoggedIn=true;
  notifyListeners();
}
void logOut(){
  isLoggedIn=false;
  notifyListeners();
}

}