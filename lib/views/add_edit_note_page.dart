import 'package:basic_crud_app/models/note_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/note_controller.dart';

class AddEditNotePage extends StatefulWidget {

  @override
  State<AddEditNotePage> createState() => _AddEditNotePageState();
}

class _AddEditNotePageState extends State<AddEditNotePage> {
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;
  final _formKey           = GlobalKey<FormState>();
  late final NoteController _controller;

  Note? _note;
  int? _index;

  @override
  void initState() {
    super.initState();
    // 1. Grab the NoteController (injected via NoteBinding)
    _controller = Get.find<NoteController>();

    // Read arguments from Get.toNamed
    final args = Get.arguments as Map<String, dynamic>?;
    if(args != null && args['note'] != null){
      _note = args['note'] as Note;
      _index = args['index'] as int;
      _titleController   = TextEditingController(text: _note!.title);
      _contentController = TextEditingController(text: _note!.content);
    }else{
      _titleController   = TextEditingController();
      _contentController = TextEditingController();
    }

  }



  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = _note != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Note' : 'Add Note'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Title Field
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                (val == null || val.trim().isEmpty) ? 'Enter a title' : null,
              ),
              const SizedBox(height: 16),

              // Content Field
              TextFormField(
                controller: _contentController,
                decoration: const InputDecoration(
                  labelText: 'Content',
                  border: OutlineInputBorder(),
                ),
                maxLines: 5,
                validator: (val) =>
                (val == null || val.trim().isEmpty) ? 'Enter some content' : null,
              ),
              const SizedBox(height: 24),

              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _onSubmit,
                  child: Text(isEditing ? 'Update' : 'Save'),
                ),
              ),
            ],
          ),
        ),
      ),
    );


  }


  void _onSubmit() {
    if (_formKey.currentState?.validate() != true) return;

    final title   = _titleController.text.trim();
    final content = _contentController.text.trim();
    final now     = DateTime.now();

    if (_note == null) {
      // CREATE
      final newNote = Note(
        title: title,
        content: content,
        timestamp: now,
      );
      _controller.addNote(newNote);
    } else {
      // UPDATE: mutate the HiveObject, then save
      final existing = _note!..title   = title
        ..content = content
        ..timestamp = now;
      _controller.updateNote(existing);
    }

    Get.back();
  }


}
