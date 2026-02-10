class Book {
  final String title;
  final String author;
  final bool isRead;

  const Book({required this.title, required this.author, this.isRead = false});

  Book copyWith({String? title, String? author, bool? isRead}) {
    return Book(
      title: title ?? this.title,
      author: author ?? this.author,
      isRead: isRead ?? this.isRead,
    );
  }
}
