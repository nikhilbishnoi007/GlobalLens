import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ArticleViewScreen extends StatefulWidget {
  final String url;
  const ArticleViewScreen({super.key,required this.url});

  @override
  State<ArticleViewScreen> createState() => _ArticleViewScreenState();
}

class _ArticleViewScreenState extends State<ArticleViewScreen> {
    late final WebViewController controller;
    int progress=0;
  @override
  void initState() {
    super.initState();
  final secureUrl = widget.url.replaceFirst('http://', 'https://');
    controller = WebViewController()
    ..setJavaScriptMode(JavaScriptMode.unrestricted)
    ..setNavigationDelegate(NavigationDelegate(
        onProgress: (p) => setState(() => progress = p),
        onWebResourceError: (error) =>
           debugPrint('WebView error: ${error.description}')
    ))
      ..loadRequest(Uri.parse(secureUrl));
  }  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Article"),),
      body: Column(
        children: [
          if (progress < 100) LinearProgressIndicator(value: progress / 100),
          Expanded(child: WebViewWidget(controller: controller)),
        ],
      ),
    );
  }
}