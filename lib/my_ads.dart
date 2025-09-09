import 'package:flutter/material.dart';

class MyAdsPage extends StatelessWidget {
  final List<Map<String, String>> myAds = [
    {
      "title": "iPhone 13 Pro",
      "price": "Rs 350,000",
      "image": "assets/photos/iphone13.jpg",
      "status": "Active"
    },
    {
      "title": "Gaming Chair",
      "price": "Rs 25,000",
      "image": "assets/photos/gamingchair.jpg",
      "status": "Sold"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Ads"),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: myAds.length,
        itemBuilder: (context, index) {
          final ad = myAds[index];
          return Card(
            elevation: 4,
            margin: EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: Image.asset(
                ad["image"]!,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
              title: Text(ad["title"]!),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Price: ${ad["price"]}"),
                  Text("Status: ${ad["status"]}"),
                ],
              ),
              trailing: Icon(Icons.more_vert),
              onTap: () {
                // Navigate to ad detail/edit page
              },
            ),
          );
        },
      ),
    );
  }
}
