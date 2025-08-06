import 'package:apiflutter/pages/photo/detail_photo_screen.dart';
import 'package:apiflutter/pages/photo/list_photo_screen.dart';
import 'package:flutter/material.dart';
import 'package:apiflutter/models/photo_model.dart';
import 'package:apiflutter/services/photo_service.dart';

class ListPhotoScreen extends StatelessWidget {
  const ListPhotoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Foto')),
      body: FutureBuilder<List<PhotoModel>>(
        future: PhotoService.ListPhoto(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final photos = snapshot.data ?? [];

          return ListView.builder(
            itemCount: photos.length,
            itemBuilder: (context, index) {
              final photo = photos[index];
              return ListTile(
                leading: Image.network(photo.thumbnailUrl),
                title: Text(photo.title),
                subtitle: Text('ID: ${photo.id}'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailPhotoScreen(photo: photo),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
