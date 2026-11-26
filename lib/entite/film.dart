class Film {
  int id;
String title;
 String nomimg;
 String description;
 double price;


Film(this.id,this.title,this.nomimg,this.description,this.price);

factory Film.fromJson(Map<String,dynamic> json){
  Film f=Film(json['id'], json['title'], json['image'], json['description'], json['price']);

  return f;
}

Map<String,dynamic> toJson(){
  return {
    'title':title,
    'description':description,
    'image':nomimg,
    'price':price
  };
}
}