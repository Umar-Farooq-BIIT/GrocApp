import 'dart:convert';
import 'dart:io';

import 'package:groc_app/Models/shopproduct.dart';
import 'package:groc_app/Models/userModel.dart';
import 'package:http/http.dart' as http;
class API 
{
 static String _baseURL='http://10.224.95.95/GrocAppService/api/';
 Future<http.Response> createUserAccount(User newUser)async{
  //Step 1 create url
  String url='${_baseURL}AccountHandling/Signup';
  // Step 2 convert object to Map
  var userMap=newUser.toMap();
  //Strp 3 convert userMap to json string
  var userJson=jsonEncode(userMap);
 return await http.post(Uri.parse(url),body: userJson,
 headers: {
  "Content-Type":"application/json"
 }
 );
}
Future<http.Response> LoginUser(String userName,String password)
async {
  String url='${_baseURL}AccountHandling/Login?username=${userName}&password=${password}';
 return await http.get(Uri.parse(url));
}
Future<http.Response> BulkUpload(List<Product> prodList,List<File> imageList)
async {
  String url='${_baseURL}ShopHandling/UploadBulkPRoduct';
  var request= http.MultipartRequest('POST', Uri.parse(url));
 var prodMapList= prodList.map((prod)=>prod.toMap()).toList();
 var prodJsonList=jsonEncode(prodMapList);
  request.fields["product"]=prodJsonList;
  for(int i=0;i<imageList.length;i++)
  {
     var imageFile= await http.MultipartFile.fromPath("P${i}",imageList[i].path);
     request.files.add(imageFile);
  }
  var streamResponce=await request.send();
  return http.Response.fromStream(streamResponce);

}

}