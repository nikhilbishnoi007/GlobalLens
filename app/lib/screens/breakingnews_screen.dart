import 'package:app/models/slider_model.dart';
import 'package:app/services/slider_data.dart';
import 'package:app/widgets/breakingnews_widget.dart';
import 'package:flutter/material.dart';

class BreakingNewsScreen extends StatefulWidget {

  const BreakingNewsScreen({super.key,});

  @override
  State<BreakingNewsScreen> createState() => _BreakingNewsScreenState();
}

class _BreakingNewsScreenState extends State<BreakingNewsScreen> {
  List<SliderModel> breakingNews = [];
  bool loading = true;
 Future<void> getSlider() async {
    SliderData slider = SliderData();
    await slider.getTopNews();
    setState(() {
      breakingNews = slider.topNews;
    });
  }

  @override
  void initState() {
    super.initState();
    getSlider();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Breaking News",
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0.0,
      ),
      body: Container(
        margin: EdgeInsets.all(1),
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: breakingNews.length,
          itemBuilder: ((context, index) {
            return BreakingNewsWidget(
              desc: breakingNews[index].description!,
              imageUrl: breakingNews[index].urlToImage!,
              title: breakingNews[index].title!,
              url: breakingNews[index].url!,
            );
          }),
        ),
      ),
    );
  }
}
