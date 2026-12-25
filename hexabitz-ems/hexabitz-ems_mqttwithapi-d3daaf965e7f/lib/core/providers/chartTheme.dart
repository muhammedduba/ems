
import 'package:material_ui/material_ui.dart';

class ThemeChart extends ChangeNotifier {
   late String adminThemes;
   late String usersThemes;
   late String formThemes;

  void changeAdminThemes(String val) {
    adminThemes = val;
    notifyListeners();
  }

   void changeUsersThemes(String val) {
     usersThemes = val;
     notifyListeners();
   }

   void changeFormThemes(String val) {
     formThemes = val;
     notifyListeners();
   }
}
