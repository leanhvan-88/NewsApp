import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';

class PostProvider with ChangeNotifier {
  List<Post> _posts = [];
  List<Post> _favorites = [];
  bool isLoading = false;

  List<Post> get posts => _posts;
  List<Post> get favorites => _favorites;

  final ApiService api = ApiService();

  Future<void> fetchPosts() async {
    try {
      isLoading = true;
      notifyListeners();

      _posts = await api.fetchPosts();

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  void toggleFavorite(Post post) {
    post.isFavorite = !post.isFavorite;

    if (post.isFavorite) {
      _favorites.add(post);
    } else {
      _favorites.remove(post);
    }

    notifyListeners();
  }
}
