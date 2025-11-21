import 'dart:convert';

import 'package:groc_app/Models/userModel.dart';
import 'package:http/http.dart' as http;
class Api 
{
  static String _baseUrl='http://10.94.165.95/GrocAppService/api/';
  Future<http.Response> createAccount(User user)async
  {
    // convert object to map
    var userMap=user.toMap();
    // convert map to json string
    var userJson=jsonEncode(userMap);
    String url='${_baseUrl}AccountHandling/SignUp';
   return await http.post(Uri.parse(url),body: userJson,
   headers: {'Content-Type':'application/json'});
  }
}