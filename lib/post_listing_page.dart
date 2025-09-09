import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
class PostListingPage extends StatefulWidget {
  @override
  _PostListingPageState createState() => _PostListingPageState();
}

class _PostListingPageState extends State<PostListingPage> {
  final _formKey = GlobalKey<FormState>();

  String title = '';
  String category = '';
  String price = '';
  String description = '';

  List<XFile> imageFiles = [];
  bool isUploading = false;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImages() async {
    try {
      final List<XFile>? pickedFiles = await _picker.pickMultiImage();
      if (pickedFiles != null) {
        setState(() {
          imageFiles.addAll(pickedFiles);
        });
      }
    } catch (e) {
      print('Error picking images: $e');
    }
  }

  Future<List<String>> uploadImages() async {
    List<String> downloadUrls = [];
    for (var img in imageFiles) {
      File file = File(img.path);
      String fileName = 'listings/${DateTime.now().millisecondsSinceEpoch}_${img.name}';
      UploadTask uploadTask =
      FirebaseStorage.instance.ref(fileName).putFile(file);

      TaskSnapshot snapshot = await uploadTask;
      String downloadUrl = await snapshot.ref.getDownloadURL();
      downloadUrls.add(downloadUrl);
    }
    return downloadUrls;
  }

  Future<void> publishListing() async {
    if (!_formKey.currentState!.validate()) return;

    if (imageFiles.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Please upload at least one image.')));
      return;
    }

    setState(() {
      isUploading = true;
    });

    _formKey.currentState!.save();

    try {
      List<String> imageUrls = await uploadImages();

      await FirebaseFirestore.instance.collection('listings').add({
        'title': title,
        'category': category,
        'price': double.tryParse(price) ?? 0,
        'description': description,
        'images': imageUrls,
        'createdAt': FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Listing published successfully!')));

      Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false);
    } catch (e) {
      print('Error publishing listing: $e');
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Failed to publish listing.')));
    } finally {
      setState(() {
        isUploading = false;
      });
    }
  }

  Widget buildImagePreview() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: imageFiles
          .map((img) => Stack(
        children: [
          Image.file(File(img.path), width: 100, height: 100, fit: BoxFit.cover),
          Positioned(
            right: 0,
            top: 0,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  imageFiles.remove(img);
                });
              },
              child: Container(
                color: Colors.black54,
                child: Icon(Icons.close, color: Colors.white),
              ),
            ),
          ),
        ],
      ))
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Post New Listing'),
      ),
      body: isUploading
          ? Center(child: CircularProgressIndicator())
          : Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Product Title'),
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter title' : null,
                onSaved: (value) => title = value ?? '',
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Category'),
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter category' : null,
                onSaved: (value) => category = value ?? '',
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Price'),
                keyboardType: TextInputType.number,
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter price' : null,
                onSaved: (value) => price = value ?? '',
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Description'),
                maxLines: 3,
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter description' : null,
                onSaved: (value) => description = value ?? '',
              ),
              SizedBox(height: 16),
              Text('Images', style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              buildImagePreview(),
              SizedBox(height: 8),
              ElevatedButton.icon(
                icon: Icon(Icons.photo_library),
                label: Text('Select Images'),
                onPressed: pickImages,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: publishListing,
                child: Text('Publish Listing'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
