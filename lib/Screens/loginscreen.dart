import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:groc_app/API/api.dart';
import 'package:groc_app/Models/loginuser.dart';
import 'package:groc_app/Screens/customerdashboard.dart';
import 'package:groc_app/Screens/registerShop.dart';
import 'package:groc_app/Screens/shopkeeperdasboard.dart';
import 'package:groc_app/Screens/signupscreen.dart';
import 'package:http/http.dart' as http;

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  String? selectedRole; // Just for demo login redirection

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome Back!",
                    style: TextStyle(
                        color: Colors.green.shade700,
                        fontSize: 32,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text("Login to continue",
                      style: TextStyle(color: Colors.grey.shade700)),
                  SizedBox(height: 40),

                  // Username
                  TextFormField(
                    controller: usernameController,
                    decoration: InputDecoration(labelText: "Username"),
                    validator: (value) =>
                        value!.isEmpty ? "Please enter username" : null,
                  ),
                  SizedBox(height: 20),

                  // Password
                  TextFormField(
                    controller: passwordController,
                    decoration: InputDecoration(labelText: "Password"),
                    obscureText: true,
                    validator: (value) =>
                        value!.isEmpty ? "Please enter password" : null,
                  ),
                  SizedBox(height: 30),

                  // Login Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                  var response=await     API().LoginUser(usernameController.text, passwordController.text);
                       if(response.statusCode==203)
                       {
                                     ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text("Invalid user name or password!")),
                        );
                       }
                       else if(response.statusCode==200)
                       {
                           String userJsonString=response.body;
                           var userJson=jsonDecode(userJsonString);
                         var user=  Logedinuser.fromMap(userJson);
                         if(user.role==2)
                         {
                                       Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => CustomerDashboard()));
                         }
                         else if(user.role==1 && user.shopid==null)
                         {
                                   Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => RegisterShop(user: user)));
                         }
                         else{
                             Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => ShopkeeperDashboard(user: user,)));
          

                         }
                       }
                      
                         
                        }
                      },
                      child: Text("Login"),
                    ),
                  ),

                  SizedBox(height: 20),

                  Center(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (_) => SignupScreen()));
                      },
                      child: Text(
                        "Don't have an account? Create one",
                        style: TextStyle(
                            color: Colors.green.shade700,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
