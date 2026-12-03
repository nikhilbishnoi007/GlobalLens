import 'package:app/models/category_model.dart';

List<CategoryModel> getCatogories() {
  return [
    CategoryModel(categoryName: "Business", image: "assets/images/business.jpg"),
    CategoryModel(categoryName: "Sports", image: "assets/images/sports.jpg"),
    CategoryModel(categoryName: "Science", image: "assets/images/science.jpg"),
    CategoryModel(categoryName:"Entertainment",image: "assets/images/entertainment.jpg")
  ];
}
