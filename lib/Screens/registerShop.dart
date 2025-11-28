import 'package:flutter/material.dart';
import 'package:groc_app/Models/loginuser.dart';

class RegisterShop extends StatefulWidget {
  Logedinuser user;
  RegisterShop({required this.user});

  @override
  State<RegisterShop> createState() => _RegisterShopState();
}

class _RegisterShopState extends State<RegisterShop> {
  TextEditingController shopNameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.user.userName+" register shop"),),
      body: Center(
        child: Column(
          children: [
            TextFormField(
              controller: shopNameController,
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){

            }, child:Text('Register Shop'))
          ],
        ),
      

      ),
    );
  }
}