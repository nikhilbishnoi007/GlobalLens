import 'package:app/models/category_model.dart';
import 'package:app/services/data.dart';
import 'package:app/widgets/home_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CategoryModel> categories = [];

  @override
  void initState() {
    categories = getCatogories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Global"),
            Text(
              "Lens",
              style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0.0,
      ),
      body:Column(
          children: [
             Container(
              margin: EdgeInsets.only(left: 16),
              height: 70,
               child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return CategoryTile(
                      image: categories[index].image!,
                      catergoryName: categories[index].categoryName!,
                    );
                  },
                ),
             ),
          ],
      ),
    );
  }
}
