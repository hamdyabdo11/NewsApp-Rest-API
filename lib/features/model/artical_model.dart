class ArticalModel {
  String ?author;
  String ?title;
  String ?description;
  String ?urlImage;
  String? publishedAt;
  String?content;
  ArticalModel({this.author,this.title,this.description,this.urlImage,this.publishedAt,this.content});

  factory ArticalModel.fromJson(Map<String,dynamic>json){
    return ArticalModel(
      author:json["author"],
      title: json["title"],
        description:json["description"],
        urlImage:json["urlToImage"],
        publishedAt:json["publishedAt"],
      content:json["content"],




    );
  }

}

