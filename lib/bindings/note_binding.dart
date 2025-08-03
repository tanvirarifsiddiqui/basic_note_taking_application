// Dependency Injection using Getx
import 'package:basic_crud_app/controllers/note_controller.dart';
import 'package:basic_crud_app/services/note_service.dart';
import 'package:get/get.dart';

class NoteBinding extends Bindings {
  @override
  void dependencies() {
    //service first
    Get.lazyPut<NoteService>(() => NoteService());

    print("dependencies of Getx");
    //controller with injected service
    Get.lazyPut<NoteController>(() => NoteController(noteService: Get.find()));
  }

}
