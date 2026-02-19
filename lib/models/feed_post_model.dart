class FeedPostModel {
  const FeedPostModel({
    required this.id,
    required this.authorName,
    required this.authorRole,
    required this.timeAgo,
    required this.content,
    required this.likes,
    required this.comments,
    required this.reposts,
    this.isPromoted = false,
  });

  final String id;
  final String authorName;
  final String authorRole;
  final String timeAgo;
  final String content;
  final int likes;
  final int comments;
  final int reposts;
  final bool isPromoted;

  FeedPostModel copyWith({
    String? id,
    String? authorName,
    String? authorRole,
    String? timeAgo,
    String? content,
    int? likes,
    int? comments,
    int? reposts,
    bool? isPromoted,
  }) {
    return FeedPostModel(
      id: id ?? this.id,
      authorName: authorName ?? this.authorName,
      authorRole: authorRole ?? this.authorRole,
      timeAgo: timeAgo ?? this.timeAgo,
      content: content ?? this.content,
      likes: likes ?? this.likes,
      comments: comments ?? this.comments,
      reposts: reposts ?? this.reposts,
      isPromoted: isPromoted ?? this.isPromoted,
    );
  }
}
