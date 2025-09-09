import 'package:flutter/material.dart';
import 'item_detail_page.dart';

class CategoryPage extends StatelessWidget {
  final String category;
  final List<Map<String, dynamic>> items;

  const CategoryPage({
    Key? key,
    required this.category,
    required this.items,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$category for Sale'),
      ),
      body: items.isEmpty
          ? Center(
        child: Text('No $category available right now.'),
      )
          : ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          final images = List<String>.from(item['images'] ?? []);
          return Card(
            elevation: 4,
            margin: EdgeInsets.only(bottom: 16),
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              leading: images.isNotEmpty
                  ? Image.asset(
                images.first,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              )
                  : Icon(Icons.image_not_supported, size: 80),
              title: Text(
                item['title'] ?? '',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Price: ',),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ItemDetailPage(item: item),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
