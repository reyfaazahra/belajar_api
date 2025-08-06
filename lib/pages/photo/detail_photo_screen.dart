import 'package:flutter/material.dart';
import 'package:apiflutter/models/photo_model.dart';

class DetailPhotoScreen extends StatelessWidget {
  final PhotoModel photo;

  const DetailPhotoScreen({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail Foto #${photo.id}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.network(photo.url),
            const SizedBox(height: 16),
            Text(
              photo.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Photo ID: ${photo.id}'),
          ],
        ),
      ),
    );
  }
}
