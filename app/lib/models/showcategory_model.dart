class ShowCategoryModel {
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? content;
  ShowCategoryModel({
    required this.author,
    required this.content,
    required this.description,
    required this.title,
    required this.url,
    required this.urlToImage,
  });
  factory ShowCategoryModel.fromJson(Map<String, dynamic> json){
   return ShowCategoryModel(
    author: json['author'] ?? '', 
    content: json['content'] ?? '', 
    description: json['description'] ?? '', 
    title: json['title'] ?? '', 
    url: json['url'] ?? '', 
    urlToImage: json['urlToImage']??''
    );
  }
}
