import 'package:get/get.dart';

import '../views/add_edit_note_page.dart';
import '../views/home_page.dart';

/// centralize your route names
class Routes {
  static const String home = '/';
  static const String addEdit = '/add-edit';

  static List<GetPage> getPages = [
    GetPage(name: Routes.home, page: () => const HomePage()),
    GetPage(name: Routes.addEdit, page: () => AddEditNotePage()),
  ];
}
