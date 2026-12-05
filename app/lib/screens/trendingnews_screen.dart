import 'package:app/models/article_model.dart';
import 'package:app/services/news.dart';
import 'package:app/widgets/trendingnews_widget.dart';
import 'package:flutter/material.dart';

class TrendingNewsScreen extends StatefulWidget {
  const TrendingNewsScreen({super.key});

  @override
  State<TrendingNewsScreen> createState() => _TrendingNewsScreenState();
}

class _TrendingNewsScreenState extends State<TrendingNewsScreen> {
  List<ArticleModel> news = [];
  bool loading = true;
  Future<void> getNews() async {
    News newsClass = News();
    await newsClass.getNews();
    setState(() {
      news = newsClass.news;
      loading = false;
    });
  }

  @override
  void initState() {
    getNews();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Trending News",
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0.0,
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : Container(
              margin: EdgeInsets.all(1),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: news.length,
                itemBuilder: ((context, index) {
                  return TrendingNewsWidget(
                    desc: news[index].description!,
                    imageUrl: news[index].urlToImage!,
                    title: news[index].title!,
                    url: news[index].url!,
                  );
                }),
              ),
            ),
    );
  }
}
