import 'package:flutter/material.dart';
import 'item_detail_page.dart';
import 'category_page.dart';
import 'package:olx/generated/assets.dart';

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {"title": "Electronics", "icon": Icons.tv},
    {"title": "Properties",  "icon": Icons.house},
    {"title": "Bikes",       "icon": Icons.two_wheeler},
    {"title": "Cars",        "icon": Icons.directions_car},
    {"title": "Furniture",   "icon": Icons.chair},
    {"title": "Shoes", "icon": Icons.directions_run}
  ];

  final List<Map<String, dynamic>> featuredItems = [
    {
      "title": "Macbook 14",
      "images": [
        Assets.assetsPhotosMackbook14,
        Assets.photosMacbook142,
        Assets.photosMacbook143
      ],
      "price": "Rs 450,000",
      "condition": "New",
      "rating": "10/10",
      "location": "Gulberg Phase 4, Lahore",
      "description": "MacBook 14-inch with M2 Pro chip, 16GB RAM, 512GB SSD.",
      "category": "Electronics",
    },
    {
      "title": "iPhone 14 Pro Max",
      "images": [
        Assets.photosIphone14,
        Assets.photosIphone142,
      ],
      "price": "Rs 60,000",
      "condition": "Used",
      "rating": "08/10",
      "location": "Gulberg Phase 4, Lahore",
      "description": "Gently used iPhone 14 Pro Max, no scratches.",
      "category": "Electronics",
    },
  ];

  final List<Map<String, dynamic>> ads = [
    {
      "title": "Nike Free Metcon",
      "price": "Rs 15,000",
      "images": ["assets/photos/nikemetcon.jpg"],
      "category": "Shoes",
    },
    {
      "title": "Sony 8K Camera",
      "price": "Rs 200,000",
      "images": ["assets/photos/Sony_8K_Camera.jpg"],
      "category": "Electronics",
    },
  ];

  final List<Map<String, dynamic>> motorBikes = [
    {
      "title": "Honda CB 200x",
      "price": "Rs 180,000",
      "condition": "New",
      "images": ["assets/photos/cb200x.jpg"],
      "category": "Bikes",
    },
    {
      "title": "Hayabusa",
      "price": "Rs 18,00,000",
      "condition": "Used",
      "images": ["assets/photos/hayabusa.jpg"],
      "category": "Bikes",
    },
  ];

  @override
  Widget build(BuildContext context) {
    // combine all items into one list for filtering
    final allItems = [...featuredItems, ...ads, ...motorBikes];

    return Scaffold(
      appBar: AppBar(
        title: Text('Marketplace'),
        actions: [
          IconButton(icon: Icon(Icons.search), onPressed: () {/* ... */}),
          IconButton(icon: Icon(Icons.notifications), onPressed: () {/* ... */}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text("Browse Categories",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories.map((category) {
                return GestureDetector(
                  onTap: () {
                    final filtered = allItems
                        .where((item) =>
                    item['category'] == category['title'])
                        .toList();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CategoryPage(
                          category: category['title'],
                          items: filtered,
                        ),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Column(children: [
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          category["icon"],
                          size: 30,
                          color: Colors.blue,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(category["title"]),
                    ]),
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(height: 20),
          buildSectionTitle("Featured"),
          ...featuredItems
              .map((item) => buildItemCard(context, item))
              .toList(),
          SizedBox(height: 20),
          buildSectionTitle("Ads"),
          ...ads.map((ad) => buildSimpleCard(context, ad)).toList(),
          SizedBox(height: 20),
          buildSectionTitle("MotorBikes"),
          ...motorBikes.map((bike) => buildItemCard(context, bike)).toList(),
        ]),
      ),
    );
  }

  Widget buildSectionTitle(String title) => Text(
    title,
    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
  );

  Widget buildItemCard(BuildContext context, Map<String, dynamic> item) {
    final images = List<String>.from(item["images"] ?? []);
    return Card(
      elevation: 4,
      margin: EdgeInsets.only(bottom: 16),
      child: ListTile(
        contentPadding: EdgeInsets.all(16),
        leading: Image.asset(images.first, width: 100, height: 100, fit: BoxFit.cover),
        title: Text(item["title"], style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (item["price"] != null) Text("Price: ${item["price"]}"),
            if (item["condition"] != null) Text("Condition: ${item["condition"]}"),
            if (item["rating"] != null) Text("Rating: ${item["rating"]}"),
            if (item["location"] != null) Text("Location: ${item["location"]}"),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ItemDetailPage(item: item)),
          );
        },
      ),
    );
  }

  Widget buildSimpleCard(BuildContext context, Map<String, dynamic> ad) {
    final images = List<String>.from(ad["images"] ?? []);
    return Card(
      elevation: 4,
      margin: EdgeInsets.only(bottom: 16),
      child: ListTile(
        contentPadding: EdgeInsets.all(16),
        leading: Image.asset(images.first, width: 100, height: 100, fit: BoxFit.cover),
        title: Text(ad["title"], style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Price: ${ad["price"]}"),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ItemDetailPage(item: ad)),
          );
        },
      ),
    );
  }
}
