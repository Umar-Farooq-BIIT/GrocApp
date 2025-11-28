import 'package:flutter/material.dart';
import 'package:groc_app/Models/loginuser.dart';
import 'package:groc_app/Screens/addnewStock.dart';
import 'package:groc_app/Screens/customerorder.dart';
import 'package:groc_app/Screens/inventoryscreen.dart';
import 'package:groc_app/Screens/reportscreen.dart';


class ShopkeeperDashboard extends StatefulWidget {
  Logedinuser user;
  ShopkeeperDashboard({required this.user});
  @override
  _ShopkeeperDashboardState createState() => _ShopkeeperDashboardState();
}

class _ShopkeeperDashboardState extends State<ShopkeeperDashboard> {
  int selectedIndex = 0;


  final List<String> titles = [
    "Customer Orders",
    "Add New Stock",
    "Inventory",
    "Reports",
  ];

  @override
  Widget build(BuildContext context) {
    
 final List<Widget> screens = [
    CustomerOrdersScreen(),
    AddStockScreen(user: widget.user,),
    InventoryScreen(),
    ReportScreen(),
  ];
     
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[selectedIndex]),
        backgroundColor: Colors.green,
      ),

      body: screens[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: "Orders",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_rounded),
            label: "Add Stock",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2),
            label: "Inventory",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Reports",
          ),
        ],
      ),
    );
  }
}
