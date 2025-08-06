import 'dart:convert';
import 'package:apiflutter/pages/photo/list_photo_screen.dart';
import 'package:http/http.dart' as http;
import 'package:apiflutter/models/photo_model.dart';
import 'package:http/http.dart%20';

class PhotoService {
  static const String photosUrl = 'https://jsonplaceholder.typicode.com/photos';

  static Future<List<PhotoModel>> ListPhoto() async {
    final response = await http.get(Uri.parse(photosUrl));

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = json.decode(response.body);
      return jsonData.map((item) => PhotoModel.fromJson(item)).toList(); 
    } else {
      throw Exception('Gagal Load Data Photo');
    }
  }
}