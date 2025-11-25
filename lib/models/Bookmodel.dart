class Bookmodel{

  final int id;
  final String imageUrl;
  final String title;
  final String author;
  final String description;
  final num price;
  final num rate;


  Bookmodel({required this.id,required this.imageUrl,required this.title,required this.author,required this.description,required this.price,required this.rate});

  factory Bookmodel.fromjson(Map<String,dynamic> json){

   return Bookmodel(
         id:  json["id"],
        imageUrl:json["imageUrl"],
       title: json["title"],
       author: json["author"],
       description: json["description"],
       price: json["price"],
       rate: json["rate"]

    );

  }


}