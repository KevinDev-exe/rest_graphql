import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/constants.dart';
import '../models/movie_model.dart';

class ApiService {
  Future<List<Movie>> getMovies() async {
    try {
      final response = await http.get(
        Uri.parse('${AppConstants.baseUrl}${AppConstants.searchEndpoint}'),
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => Movie.fromJson(json)).toList();
      } else {
        throw Exception('Error al cargar películas');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}