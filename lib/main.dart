import 'package:basic_crud_app/bindings/note_binding.dart';
import 'package:basic_crud_app/models/note_model.dart';
import 'package:basic_crud_app/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/adapters.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //1. initialize Hive for Flutter
  await Hive.initFlutter();
  // 2. Register the TypeAdapter generated for Note
  Hive.registerAdapter(NoteAdapter()); // from models/note_model.dart

  //3. Open a box to store Note objects
  await Hive.openBox<Note>('notesBox');
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: NoteBinding(),
      title: 'Flutter Demo',
      initialRoute: Routes.home,
      getPages: Routes.getPages,
    );
  }
}
