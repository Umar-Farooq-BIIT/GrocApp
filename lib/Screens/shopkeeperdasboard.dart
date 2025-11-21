import 'package:flutter/material.dart';

class ShopkeeperDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shopkeeper Dashboard"),
        backgroundColor: Colors.green,
      ),
      body: Center(child: Text("Welcome Shopkeeper!", style: TextStyle(fontSize: 24))),
    );
  }
}
