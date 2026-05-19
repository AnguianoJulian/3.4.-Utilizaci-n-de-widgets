class Movie {

  final String id;
  final String titulo;
  final int anio;
  final String director;
  final String genero;
  final String sinopsis;
  final String imagen;

  Movie({
    required this.id,
    required this.titulo,
    required this.anio,
    required this.director,
    required this.genero,
    required this.sinopsis,
    required this.imagen,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {

    return Movie(

      id: json['_id'] ?? '',

      titulo: json['titulo'] ?? '',

      anio: json['anio'] ?? 0,

      director: json['director'] ?? '',

      genero: json['genero'] ?? '',

      sinopsis: json['sinopsis'] ?? '',

      imagen: json['imagen'] ?? '',
    );
  }
}