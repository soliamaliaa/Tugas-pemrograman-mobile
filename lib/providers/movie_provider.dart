import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/movie.dart';
import '../services/db_helper.dart';

class MovieProvider with ChangeNotifier {
  List<Movie> _movies = []; // Dari API
  List<Movie> _watchlist = []; // Dari Lokal
  bool _isLoading = false;
  String _error = '';

  List<Movie> get movies => _movies;
  List<Movie> get watchlist => _watchlist;
  bool get isLoading => _isLoading;
  String get error => _error;

  // Fetch dari API TMDB
  Future<void> fetchMovies() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final response = await http.get(Uri.parse(
          'https://api.themoviedb.org/3/movie/popular?api_key=fa3c38def08469c945bc326ae25437ec'));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _movies = (data['results'] as List).map((json) => Movie.fromJson(json)).toList();
        _error = '';
      } else {
        _error = 'Gagal mengambil data';
      }
    } catch (e) {
      _error = 'Cek koneksi internet Anda';
    }

    _isLoading = false;
    notifyListeners();
  }

  // Load Database Lokal
  Future<void> loadWatchlist() async {
    _watchlist = await DBHelper().getWatchlist();
    notifyListeners();
  }

  // Tambah ke Favorit
  Future<void> addToWatchlist(Movie movie) async {
    await DBHelper().insertMovie(movie);
    await loadWatchlist();
  }

  // Hapus dari Favorit
  Future<void> removeFromWatchlist(int id) async {
    await DBHelper().deleteMovie(id);
    await loadWatchlist();
  }
}