import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../database/database_helper.dart';
import '../models/note.dart';

class AddEditPage extends StatefulWidget {
  final Note? note;

  const AddEditPage({super.key, this.note});

  @override
  State<AddEditPage> createState() => _AddEditPageState();
}

class _AddEditPageState extends State<AddEditPage> {

  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final tagsController = TextEditingController();

  DateTime? deadline;

  @override
  void initState() {
    super.initState();

    if (widget.note != null) {
      titleController.text = widget.note!.title;
      contentController.text = widget.note!.content;
      tagsController.text = widget.note!.tags ?? '';
      deadline = widget.note!.deadline;
    }
  }

  Future saveNote() async {

    final note = Note(
      id: widget.note?.id,
      title: titleController.text,
      content: contentController.text,
      tags: tagsController.text.isEmpty ? null : tagsController.text,
      createdAt: widget.note?.createdAt ?? DateTime.now(),
      deadline: deadline,
    );

    if (widget.note == null) {
      await DatabaseHelper.instance.create(note);
    } else {
      await DatabaseHelper.instance.update(note);
    }

    if (!mounted) return;
    Navigator.pop(context);
  }

  Future pickDeadline() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      initialDate: deadline ?? DateTime.now(),
    );

    if (date != null) {
      setState(() {
        deadline = date;
      });
    }
  }

  Widget buildGlassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 20,
          sigmaY: 20,
        ),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.25),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
            ),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget buildTextField(
      {required TextEditingController controller,
        required String label,
        int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        style: const TextStyle(fontSize: 16),
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white.withOpacity(0.6),
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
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
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          widget.note == null ? "Add Note" : "Edit Note",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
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

        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: buildGlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  buildTextField(
                    controller: titleController,
                    label: "Title",
                  ),

                  buildTextField(
                    controller: contentController,
                    label: "Content",
                    maxLines: 3,
                  ),

                  buildTextField(
                    controller: tagsController,
                    label: "Tags (comma separated)",
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          deadline == null
                              ? "No deadline selected"
                              : "Deadline: ${DateFormat('yyyy-MM-dd').format(deadline!)}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      ElevatedButton(
                        onPressed: pickDeadline,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.yellow.shade700,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: const Text("Pick Date"),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: saveNote,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        backgroundColor: Colors.amber,
                        elevation: 10,
                        shadowColor: Colors.amberAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: const Text(
                        "Save Note",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}