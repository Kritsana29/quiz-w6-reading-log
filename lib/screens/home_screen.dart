import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> _books = [];

  Future<void> _openAddScreen() async {
    final addedBook = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted || addedBook == null) return;

    setState(() => _books.add(addedBook));
  }

  Future<void> _openDetailScreen(Book book) async {
    final finished = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(book: book)),
    );
    if (!mounted || finished != true) return;

    setState(() => book.finished = true);
  }

  @override
  Widget build(BuildContext context) {
    final finishedCount = _books.where((book) => book.finished).length;

    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddScreen,
        tooltip: 'เพิ่มหนังสือ',
        child: const Icon(Icons.add),
      ),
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
    return InkWell(
      onTap: () => _openDetailScreen(book),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            CircleAvatar(child: Text('${book.pages}')),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                book.title,
                style: book.finished
                    ? const TextStyle(decoration: TextDecoration.lineThrough)
                    : null,
              ),
            ),
            const SizedBox(width: 12),
            Icon(
              book.finished ? Icons.check_circle : Icons.menu_book,
              semanticLabel: book.finished ? 'อ่านจบแล้ว' : 'ยังอ่านไม่จบ',
            ),
          ],
        ),
      ),
    );
  }
}
