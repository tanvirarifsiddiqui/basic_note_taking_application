import 'package:basic_crud_app/models/note_model.dart';
import 'package:basic_crud_app/services/note_service.dart';
import 'package:get/get.dart';

class NoteController extends GetxController{
final NoteService noteService;

List<Note> notes = [];
NoteController({required this.noteService});

@override
  void onInit() {
    super.onInit();
    loadNotes();
  }

void loadNotes(){
  notes = noteService.getAllNotes();
  update();
}

Future<void> addNote(Note note) async {
  await noteService.addNote(note);
  loadNotes();
}

Future<void> updateNote(Note note)async{
  await noteService.updateNote(note);
  loadNotes();
}

Future<void> deleteNote(int index) async{
  await noteService.deleteNote(index);
  loadNotes();
}

}