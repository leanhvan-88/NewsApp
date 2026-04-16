class Post {
  final int id;
  final String title;
  final String body;
  bool isFavorite;

  Post({
    required this.id,
    required this.title,
    required this.body,
    this.isFavorite = false,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(id: json['id'], title: json['title'], body: json['body']);
  }
}
