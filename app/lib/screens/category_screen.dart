import 'package:app/models/showcategory_model.dart';
import 'package:app/services/showcategory.dart';
import 'package:app/widgets/category_widget.dart';
import 'package:flutter/material.dart';

class CategoryScreen extends StatefulWidget {
  final String name;
  const CategoryScreen({super.key, required this.name});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  List<ShowCategoryModel> showCategories = [];
  bool loading = true;
  Future<void> getNews() async {
    ShowCategoryNews newsClass = ShowCategoryNews();
    await newsClass.getCategories(widget.name);
    setState(() {
      showCategories = newsClass.showCategories;
      loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.name,
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0.0,
      ),
      body: Container(
        margin: EdgeInsets.all(1),
        child: ListView.builder(
          shrinkWrap: true,
          // physics: const NeverScrollableScrollPhysics(),
          itemCount: showCategories.length,
          itemBuilder: ((context, index) {
            return CategoryWidget(
              desc: showCategories[index].description!,
              imageUrl: showCategories[index].urlToImage!,
              title: showCategories[index].title!,
              url: showCategories[index].url!,
            );
          }),
        ),
      ),
    );
  }
}
