class User{
  String userName;
  String password;
  int role;
  String city;
  User({required this.userName,required this.city,
  required this.password,required this.role});
  Map<String,dynamic> toMap(){
    return{
      "userName":userName,
      "password":password,
      "city":city,
      "role":role
    };

  }

}