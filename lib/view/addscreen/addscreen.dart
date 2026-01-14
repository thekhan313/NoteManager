import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AddScreen extends StatefulWidget {
  final String? noteId;
  final String? existingTitle;
  final String? existingContent;

  const AddScreen({
    super.key,
    this.noteId,
    this.existingTitle,
    this.existingContent,
  });

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  bool _loading = false;

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void initState() {
    super.initState();
    if (widget.existingTitle != null) {
      _titleController.text = widget.existingTitle!;
    }
    if (widget.existingContent != null) {
      _contentController.text = widget.existingContent!;
    }
  }

  Future<void> _saveNote() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    try {
      final user = _auth.currentUser!;
      final data = {
        'title': _titleController.text.trim(),
        'content': _contentController.text.trim(),
        'userId': user.uid,
        'createdAt': Timestamp.now(),
      };

      if (widget.noteId == null) {
        // Add new note
        await _db.collection('notes').add(data);
      } else {
        // Update existing note
        await _db.collection('notes').doc(widget.noteId).update(data);
      }

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error saving note: $e")));
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.noteId != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? "Edit Note" : "Add Note")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: "Title"),
                validator: (val) =>
                    val == null || val.isEmpty ? "Title required" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _contentController,
                decoration: const InputDecoration(labelText: "Description"),
                maxLines: 5,
                validator: (val) =>
                    val == null || val.isEmpty ? "Description required" : null,
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _loading ? null : _saveNote,
                  child: _loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(isEdit ? "Save Changes" : "Add Note"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
