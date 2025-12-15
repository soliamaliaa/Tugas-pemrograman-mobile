class Movie {
  final int id;
  final String title;
  final String overview;
  final String posterPath;

  Movie({required this.id, required this.title, required this.overview, required this.posterPath});

  // Dari JSON API ke Object
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],
      title: json['title'],
      overview: json['overview'],
      posterPath: json['poster_path'] ?? '',
    );
  }

  // Dari Object ke Map (untuk Database Lokal)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'overview': overview,
      'posterPath': posterPath,
    };
  }
}