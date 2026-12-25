import 'dart:io';

import 'package:ems/core/shared_widgets/save_exel_file/adstract_save.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class SaveImpl extends BaseSave {
  @override
  void save(content, pageName) async {
    if (Platform.isIOS || Platform.isAndroid) {
      Directory tempDir = await getTemporaryDirectory();
      String tempPath = tempDir.path;
      var path = '$tempPath/file.xlsx';
      final file = await File(path).create();
      await file.writeAsBytes(content);
      await Share.shareFiles(
        [path],
        //  mimeTypes: ["image/png"],
      );
    } else {
      //NOT running on the web! You can check for additional platforms here.
      print('not web');
      String? selectedDirectory = await FilePicker.platform.saveFile(
          fileName:
              '$pageName ${DateTime.now().toString().replaceAll(RegExp(r'[<>:\/\\|?*"]'), '-')}',
          allowedExtensions: ['.xlsx'],
          type: FileType.custom);

      if (selectedDirectory == null) {
        // User canceled the picker
        return;
      }
      var path = selectedDirectory;
      await File(path! + '.xlsx').writeAsBytes(content);
    }
  }
}
