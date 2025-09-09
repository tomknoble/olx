import 'package:flutter/material.dart';

class ItemDetailPage extends StatelessWidget {
  final Map<String, dynamic> item;

  ItemDetailPage({required this.item});

  @override
  Widget build(BuildContext context) {
    List<String> images = List<String>.from(item["images"] ?? []);
    return Scaffold(
      appBar: AppBar(
        title: Text(item["title"] ?? "Item Detail"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Carousel of images
              SizedBox(
                height: 250,
                child: PageView.builder(
                  itemCount: images.length,
                  itemBuilder: (context, index) {
                    return Image.asset(
                      images[index],
                      fit: BoxFit.contain,
                      width: double.negativeInfinity,
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              Text(
                item["title"] ?? "",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text("Price: ${item["price"] ?? ""}"),
              Text("Condition: ${item["condition"] ?? ""}"),
              if (item["rating"] != null) Text("Rating: ${item["rating"]}"),
              Text("Location: ${item["location"] ?? ""}"),
              SizedBox(height: 20),
              Text(
                "Description",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(item["description"] ?? "No description available."),
              SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  // Add contact functionality
                },
                icon: Icon(Icons.phone),
                label: Text('Contact Seller'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
