class Product
{
  int shopId;
  String name;
  String price;
  Product({required this.shopId,required this.name,required this.price});
  Map<String,dynamic> toMap()
  {
    return {
     "shopid":shopId,
     "name":name,
     "price":price
    };
  }
}