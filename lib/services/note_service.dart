import 'package:hive/hive.dart';

import '../models/note_model.dart';

class NoteService {
  final Box<Note> _box = Hive.box<Note>('notesBox');
  
  Future<void> addNote(Note note) async {
    try{
      await _box.add(note);
    } catch (e){
      print("Error adding note: $e");
    }
  }

  List<Note> getAllNotes(){
    try{
      return _box.values.toList();
    }catch (e){
      print("Error reading note: $e");
      return [];
    }
  }

  Future<void> update(int index, Note note) async {
    _box.putAt(index, note);
  }

  Future<void> updateNote(Note note)async{
    try{
      await note.save();
    }catch (e){
      print("Error Updating Note: $e");
    }
  }

  Future<void> deleteNote(int index) async {
    try{
      await _box.deleteAt(index);
    } catch (e, stk) {
    print('Error deleting note: $e\n$stk');
    }
  }
}