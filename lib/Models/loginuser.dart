class Logedinuser{
  String userName;
  int role;
  String ?profileImage;
  int ? shopid;
  Logedinuser({required this.userName,required this.role,this.profileImage,this.shopid});
  factory Logedinuser.fromMap(Map<String,dynamic> userMap)
  {
    return Logedinuser(userName: userMap["userName"], 
                        role: userMap["role"],
                        profileImage: userMap["profileImagePath"],
                        shopid: userMap["id"]
                        );
  }

}