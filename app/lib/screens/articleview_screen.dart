import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ArticleViewScreen extends StatefulWidget {
  final String url;
  const ArticleViewScreen({super.key, required this.url});

  @override
  State<ArticleViewScreen> createState() => _ArticleViewScreenState();
}

class _ArticleViewScreenState extends State<ArticleViewScreen> {
  late final WebViewController controller;
  final ValueNotifier<int> progress = ValueNotifier<int>(0);
  @override
  void initState() {
    super.initState();
    final secureUrl = widget.url.replaceFirst('http://', 'https://');
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (p) => setState(() => progress.value = p),
          onWebResourceError: (error) =>
              debugPrint('WebView error: ${error.description}'),
        ),
      )
      ..loadRequest(Uri.parse(secureUrl));
  }

  @override
  void dispose() {
    progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await controller.canGoBack()) {
          controller.goBack();
        } else if (context.mounted) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Global"),
              Text(
                "Lens",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          centerTitle: true,
          elevation: 0.0,
        ),
        body: Column(
          children: [
            ValueListenableBuilder<int>(
              valueListenable: progress,
              builder: (context, value, _) {
                if (value >= 100) return const SizedBox.shrink();
                return LinearProgressIndicator(value: value / 100);
              },
            ),
            Expanded(child: WebViewWidget(controller: controller)),
          ],
        ),
      ),
    );
  }
}
