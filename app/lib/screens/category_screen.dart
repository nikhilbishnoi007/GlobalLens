import 'package:flutter/material.dart';

class CategoryScreen extends StatefulWidget {
  final String name;
  const CategoryScreen({super.key,required this.name});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
                widget.name,
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
          centerTitle: true,
          elevation: 0.0,
        ),
        body: Container(
          margin: EdgeInsets.all(1),
          child: Column(
            
          ),
        ),

    );
  }
}