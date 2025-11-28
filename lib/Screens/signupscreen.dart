import 'package:flutter/material.dart';
import 'package:groc_app/API/api.dart';
import 'package:groc_app/Models/userModel.dart';
import 'package:http/http.dart' as http;

class SignupScreen extends StatefulWidget {
  @override
  _SignupScreenState createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController cityController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  String? role; // Customer or Shopkeeper

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                Text(
                  "Create Account",
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade700),
                ),
                SizedBox(height: 30),

                // Username
                TextFormField(
                  controller: usernameController,
                  decoration: InputDecoration(labelText: "User Name"),
                  validator: (value) =>
                      value!.isEmpty ? "Please enter username" : null,
                ),
                SizedBox(height: 20),

                // Password
                TextFormField(
                  controller: passwordController,
                  decoration: InputDecoration(labelText: "Password"),
                  obscureText: true,
                  validator: (value) => value!.length < 4
                      ? "Password must be at least 4 characters"
                      : null,
                ),

                
                SizedBox(height: 20),

                // Confirm Password
                TextFormField(
                  controller: confirmPasswordController,
                  decoration: InputDecoration(labelText: "Confirm Password"),
                  obscureText: true,
                  validator: (value) =>
                      value != passwordController.text
                          ? "Passwords do not match"
                          : null,
                ),
                SizedBox(height: 20),
                 

                // City
                TextFormField(
                  controller: cityController,
                  decoration: InputDecoration(labelText: "City"),
             
                  validator: (value) => value!.length < 4
                      ? "Enter City"
                      : null,
                ),

                // Role Selection
                Text(
                  "Select Role",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade700),
                ),
                SizedBox(height: 10),

                DropdownButtonFormField<String>(
                  decoration: InputDecoration(),
                  items: ["Customer", "Shopkeeper"]
                      .map((e) => DropdownMenuItem(
                            child: Text(e),
                            value: e,
                          ))
                      .toList(),
                  onChanged: (value) => role = value,
                  validator: (value) =>
                      value == null ? "Please select a role" : null,
                ),
                SizedBox(height: 40),

                // Create Account Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async{
                      if (_formKey.currentState!.validate()) {
                        
                        User newUser=User(city: cityController.text,
                        userName: usernameController.text,
                        password: passwordController.text,
                        role: role=="Customer"?1:2);

                 http.Response response=await      API().createUserAccount(newUser);
                 if(response.statusCode==201){
                   ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text("ACCOUNT CREATED!")),
                        );
                        Navigator.pop(  context);

                 }
                 else if(response.statusCode==500){
                   ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text("USER Name ALREADY CREATED!")),
                        );
                       
                 }
                 else{
                   ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text("Error Occured..!")),
                        );
                       
                 }                        
                      }
                    },
                    child: Text("Create Account"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
