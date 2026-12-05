import 'package:app/models/article_model.dart';
import 'package:app/models/category_model.dart';
import 'package:app/models/slider_model.dart';
import 'package:app/screens/articleview_screen.dart';
import 'package:app/screens/breakingnews_screen.dart';
import 'package:app/screens/trendingnews_screen.dart';
import 'package:app/services/data.dart';
import 'package:app/services/news.dart';
import 'package:app/services/slider_data.dart';
import 'package:app/widgets/home_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CategoryModel> categories = [];
  List<SliderModel> sliders = [];
  List<ArticleModel> articles = [];
  int activeIndex = 0;
  bool loading = true;

  Future<void> getNews() async {
    News newsClass = News();
    await newsClass.getNews();
    setState(() {
      articles = newsClass.news;
      loading = false;
    });
  }

  Future<void> getSlider() async {
    SliderData slider = SliderData();
    await slider.getTopNews();
    setState(() {
      sliders = slider.topNews;
    });
  }

  Future<void> refreshNews() async {
    final newsClass = News();
    SliderData slider = SliderData();
    await Future.wait([newsClass.getNews(), slider.getTopNews()]);
    if (!mounted) return;
    setState(() {
      if (slider.topNews.isNotEmpty) {
        sliders = slider.topNews;
        activeIndex = 0;
      }
      if (newsClass.news.isNotEmpty) {
        articles = newsClass.news;
      }
    });
  }

  @override
  void initState() {
    categories = getCatogories();
    getSlider();
    getNews();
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
      body: loading
          ? Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: refreshNews,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                      child: Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Text(
                            "Breaking News!",
                            style: TextStyle(fontSize: 18, fontWeight: .bold),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BreakingNewsScreen(),
                                ),
                              );
                            },
                            child: Text(
                              "View All",
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 16,
                                fontWeight: .w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    CarouselSlider.builder(
                      itemCount: 5,
                      itemBuilder: (context, index, realIndex) {
                        String image = sliders[index].urlToImage!;
                        String name = sliders[index].title!;
                        String url = sliders[index].url!;
                        return buildImage(image, name, url, index);
                      },
                      options: CarouselOptions(
                        height: 200,
                        autoPlay: true,
                        viewportFraction: 1,
                        enlargeCenterPage: true,
                        enlargeStrategy: CenterPageEnlargeStrategy.height,
                        onPageChanged: (index, reason) {
                          setState(() {
                            activeIndex = index;
                          });
                        },
                      ),
                    ),
                    SizedBox(height: 30.0),
                    Center(child: buildIndicator()),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                      child: Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Text(
                            "Trending News!",
                            style: TextStyle(fontSize: 18, fontWeight: .bold),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => TrendingNewsScreen(),
                                ),
                              );
                            },
                            child: Text(
                              "View All",
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 16,
                                fontWeight: .w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 10,
                      itemBuilder: ((context, index) {
                        return BlogTile(
                          desc: articles[index].description!,
                          imageUrl: articles[index].urlToImage!,
                          title: articles[index].title!,
                          url: articles[index].url!,
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget buildImage(String image, String name, String url, int index) =>
      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ArticleViewScreen(url: url),
            ),
          );
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Stack(
              children: [
                CachedNetworkImage(
                  imageUrl: image,
                  fit: BoxFit.cover,
                  width: MediaQuery.of(context).size.width,
                  height: 200,
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    color: Colors.black38,
                    child: Text(
                      name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
  Widget buildIndicator() => AnimatedSmoothIndicator(
    activeIndex: activeIndex,
    count: 5,
    effect: SlideEffect(
      dotWidth: 12,
      dotHeight: 8,
      activeDotColor: Colors.blue,
    ),
  );
}
