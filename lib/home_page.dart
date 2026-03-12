import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../database/database_helper.dart';
import '../models/note.dart';
import 'add_edit_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<Note> notes = [];

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future loadNotes() async {
    final data = await DatabaseHelper.instance.readAllNotes();
    setState(() => notes = data);
  }

  Future deleteNote(int id) async {
    await DatabaseHelper.instance.delete(id);
    loadNotes();
  }

  Widget buildTag(String tag) {
    return Container(
      margin: const EdgeInsets.only(right: 6, top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.amber.shade300,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(tag, style: const TextStyle(fontSize: 12)),
    );
  }

  Widget glassCard(Note note) {

    final tags = note.tags?.split(',') ?? [];

    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.3),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withOpacity(.4)),
          ),
          child: InkWell(
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditPage(note: note),
                ),
              );
              loadNotes();
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  note.title,
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 6),

                Text(note.content),

                const SizedBox(height: 10),

                Text(
                  "Created: ${DateFormat('yyyy-MM-dd').format(note.createdAt)}",
                  style: const TextStyle(fontSize: 12),
                ),

                if (note.deadline != null)
                  Text(
                    "Deadline: ${DateFormat('yyyy-MM-dd').format(note.deadline!)}",
                    style: const TextStyle(fontSize: 12),
                  ),

                Wrap(
                  children: tags.map((t) => buildTag(t.trim())).toList(),
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      deleteNote(note.id!);
                    },
                  ),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFFFF4C2),

      appBar: AppBar(
        title: const Text("My Notes"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        child: const Icon(Icons.add),
        onPressed: () async {

          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEditPage(),
            ),
          );

          loadNotes();
        },
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFF8D6),
              Color(0xFFFFE066),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.all(16),

          child: notes.isEmpty
              ? const Center(child: Text("No Notes Yet"))
              : ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {

              final note = notes[index];

              return glassCard(note);
            },
          ),
        ),
      ),
    );
  }
}