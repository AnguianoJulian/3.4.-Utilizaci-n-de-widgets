import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class ApiService {

  static const String baseUrl =
      'http://localhost:3000';

  Future<List<Movie>> getMovies() async {

    final response =
        await http.get(
      Uri.parse('$baseUrl/movies'),
    );

    if (response.statusCode == 200) {

      List jsonData =
          json.decode(response.body);

      return jsonData
          .map((e) =>
              Movie.fromJson(e))
          .toList();

    } else {

      throw Exception(
          'Error al cargar películas');
    }
  }

  Future<void> addMovie({
    required String titulo,
    required int anio,
    required String director,
    required String genero,
    required String sinopsis,
    required String imagen,
  }) async {

    await http.post(
      Uri.parse('$baseUrl/movies'),

      headers: {
        'Content-Type':
            'application/json',
      },

      body: json.encode({
        'titulo': titulo,
        'anio': anio,
        'director': director,
        'genero': genero,
        'sinopsis': sinopsis,
        'imagen': imagen,
      }),
    );
  }

  Future<void> updateMovie({
    required String id,
    required String titulo,
    required int anio,
    required String director,
    required String genero,
    required String sinopsis,
    required String imagen,
  }) async {

    await http.put(
      Uri.parse(
          '$baseUrl/movies/$id'),

      headers: {
        'Content-Type':
            'application/json',
      },

      body: json.encode({
        'titulo': titulo,
        'anio': anio,
        'director': director,
        'genero': genero,
        'sinopsis': sinopsis,
        'imagen': imagen,
      }),
    );
  }

  Future<void> deleteMovie(
      String id) async {

    await http.delete(
      Uri.parse(
          '$baseUrl/movies/$id'),
    );
  }
}