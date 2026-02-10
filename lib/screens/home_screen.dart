import 'package:flutter/material.dart';
import '../models/book.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> books = [
    const Book(title: '1984', author: 'George Orwell'),
    const Book(title: 'Sapiens', author: 'Yuval Noah Harari', isRead: true),
    const Book(title: 'The Alchemist', author: 'Paulo Coelho'),
  ];

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final int totalCount = books.length;
    final int readCount = books.where((b) => b.isRead).length;
    final int unreadCount = books.where((b) => !b.isRead).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Tracker 📚'),
        centerTitle: true,
        elevation: 2,
      ),
      body: Column(
        children: [
          // 🔹 INFO CARD (Mini dashboard)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildInfoItem(
                      icon: Icons.library_books,
                      label: 'Total',
                      value: totalCount.toString(),
                    ),
                    _buildInfoItem(
                      icon: Icons.check_circle,
                      label: 'Read',
                      value: readCount.toString(),
                      color: Colors.green,
                    ),
                    _buildInfoItem(
                      icon: Icons.hourglass_empty,
                      label: 'Unread',
                      value: unreadCount.toString(),
                      color: Colors.orange,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 🔹 BOOK LIST
          Expanded(
            child: books.isEmpty
                ? const Center(
                    child: Text(
                      'No books added yet 📭',
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    itemCount: books.length,
                    itemBuilder: (context, index) {
                      final book = books[index];

                      return Dismissible(
                        key: ValueKey('${book.title}-$index'),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            color: Colors.red.shade400,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (_) {
                          setState(() {
                            books.removeAt(index);
                          });
                        },
                        child: Card(
                          elevation: 3,
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          color: book.isRead
                              ? Colors.green.shade50
                              : Colors.white,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.deepPurple.shade100,
                              child: Text(
                                book.title[0],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurple,
                                ),
                              ),
                            ),
                            title: Text(
                              book.title,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                decoration: book.isRead
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            subtitle: Text(book.author),
                            trailing: Icon(
                              book.isRead
                                  ? Icons.check_circle_rounded
                                  : Icons.book_outlined,
                              color: book.isRead
                                  ? Colors.green
                                  : Colors.deepPurple,
                            ),
                            onTap: () {
                              setState(() {
                                books[index] = book.copyWith(
                                  isRead: !book.isRead,
                                );
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      // 🔹 FAB
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add),
        onPressed: _showAddBookSheet,
      ),
    );
  }

  // 🔹 BottomSheet
  void _showAddBookSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Add a new book 📖',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Book Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _authorController,
                decoration: const InputDecoration(
                  labelText: 'Author',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    if (_titleController.text.isEmpty ||
                        _authorController.text.isEmpty)
                      return;

                    setState(() {
                      books.add(
                        Book(
                          title: _titleController.text,
                          author: _authorController.text,
                        ),
                      );
                    });

                    _titleController.clear();
                    _authorController.clear();
                    Navigator.pop(context);
                  },
                  child: const Text('Add Book', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // 🔹 Info item widget
  Widget _buildInfoItem({
    required IconData icon,
    required String label,
    required String value,
    Color color = Colors.deepPurple,
  }) {
    return Column(
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
