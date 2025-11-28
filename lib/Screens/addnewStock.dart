import 'dart:io';
import 'package:flutter/material.dart';
import 'package:groc_app/API/api.dart';
import 'package:groc_app/Models/loginuser.dart';
import 'package:groc_app/Models/shopproduct.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class AddStockScreen extends StatefulWidget {
  Logedinuser user;
  
  AddStockScreen({required this.user});
  @override
  _AddStockScreenState createState() => _AddStockScreenState();
}

class _AddStockScreenState extends State<AddStockScreen> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController productNameController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  File? selectedImage;
  List<File> imageList=[];
  List<Product> prodList=[];


  Future pickImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => selectedImage = File(image.path));
    }
  }

  void addToList() {
    if (_formKey.currentState!.validate() && selectedImage != null) {
     Product p= Product(shopId: widget.user.shopid!, name: productNameController.text, 
      price: priceController.text);
      imageList.add(selectedImage!);
      prodList.add(p);
     


      productNameController.clear();
      priceController.clear();
      selectedImage = null;
      setState(() {});
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all fields and add an image")),
      );
    }
  }

  Future<void> submitData() async {
    // You will replace this with API call later
   await API().BulkUpload(prodList,imageList);
  
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Success"),
        content: Text("Data submitted successfully!"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
             
              setState(() {});
            },
            child: Text("OK", style: TextStyle(color: Colors.green)),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  // Product Name
                  TextFormField(
                    controller: productNameController,
                    decoration: InputDecoration(labelText: "Product Name"),
                    validator: (value) =>
                        value!.isEmpty ? "Enter product name" : null,
                  ),
                  SizedBox(height: 15),

                  // Product Price
                  TextFormField(
                    controller: priceController,
                    decoration: InputDecoration(labelText: "Price"),
                    keyboardType: TextInputType.number,
                    validator: (value) =>
                        value!.isEmpty ? "Enter price" : null,
                  ),
                  SizedBox(height: 15),

                  // Image Picker
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: pickImage,
                        child: Text("Select Image"),
                      ),
                      SizedBox(width: 20),
                      selectedImage != null
                          ? Image.file(
                              selectedImage!,
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            )
                          : Text("No image selected")
                    ],
                  ),
                  SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: addToList,
                    child: Text("Add to List"),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // LIST OF STOCK ITEMS
            Expanded(
              child: ListView.builder(
                itemCount: prodList.length,
                itemBuilder: (_, index) {
                  final item = prodList[index];
                  return Card(
                    child: ListTile(
                      leading: Image.file(imageList[index], width: 50, height: 50),
                      title: Text(item.name),
                      subtitle: Text("Price: ${item.price}"),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 10),

            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: prodList.isEmpty ? null : submitData,
                child: Text("Submit"),
              ),
            ),
          ],
        ),
      );
  }
}
