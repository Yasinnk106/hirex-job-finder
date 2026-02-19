import 'package:flutter/material.dart';

import '../models/feed_post_model.dart';
import '../services/feed_dummy_data.dart';

class FeedProvider extends ChangeNotifier {
  final List<FeedPostModel> _posts = List<FeedPostModel>.from(FeedDummyData.posts);
  final Set<String> _connectedUserNames = <String>{};

  List<FeedPostModel> get posts => List<FeedPostModel>.unmodifiable(_posts);
  List<Map<String, String>> get connectionSuggestions => FeedDummyData.connectionSuggestions;
  List<Map<String, String>> get notifications => FeedDummyData.notifications;
  bool isConnected(String name) => _connectedUserNames.contains(name);

  void toggleLike(String postId) {
    final index = _posts.indexWhere((post) => post.id == postId);
    if (index == -1) {
      return;
    }
    final current = _posts[index];
    _posts[index] = current.copyWith(likes: current.likes + 1);
    notifyListeners();
  }

  void connect(String name) {
    _connectedUserNames.add(name);
    notifyListeners();
  }
}
