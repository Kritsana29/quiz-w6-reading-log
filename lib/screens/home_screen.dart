import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> _books = [];

  @override
  Widget build(BuildContext context) {
    final finishedCount = _books.where((book) => book.finished).length;

    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text('อ่านจบ $finishedCount/${_books.length} เล่ม'),
          ),
          Expanded(
            child: _books.isEmpty
                ? const Center(child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                    itemCount: _books.length,
                    itemBuilder: (context, index) => _buildRow(_books[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(Book book) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          CircleAvatar(child: Text('${book.pages}')),
          const SizedBox(width: 12),
          Expanded(child: Text(book.title)),
          const SizedBox(width: 12),
          const Icon(Icons.menu_book),
        ],
      ),
    );
  }
}
