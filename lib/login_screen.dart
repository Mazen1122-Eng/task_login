import 'package:flutter/material.dart';

class Login extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         backgroundColor: Colors.grey,
        centerTitle: true,
        title: Text("Sign up page"),
      ),
        body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('login.jpeg', height: 100, fit: BoxFit.contain),
          datafield("Email"),
          SizedBox(height: 20),
          datafield("Password"),
         SizedBox(height: 20),
          appButton("sign up"),
           SizedBox(height: 20),
           appButton("login")
        ],
      ),
    ));
  }

/////////////////////// Widgets Mehods ///////////////////
//////////////////////////////////////////////////////////
Widget datafield(String lable) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 14),
    child: TextField(
      decoration: InputDecoration(
        labelText: lable,
        border: const OutlineInputBorder(),
     
      )
    ),
  );
}
  Widget appButton(String buttomname) {
    return GestureDetector(
      onTap: null,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(12),
        ),
        height: 40,
        width: 360,
        child: Center(child: Text(buttomname)),
      ),
    );
  }
}