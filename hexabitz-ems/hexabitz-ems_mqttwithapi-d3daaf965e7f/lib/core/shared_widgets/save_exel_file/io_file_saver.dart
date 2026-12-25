import 'dart:io';
import 'dart:typed_data';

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
      await SharePlus.instance.share(ShareParams(files: [XFile(path)]));
    } else {
      //NOT running on the web! You can check for additional platforms here.
      print('not web');
      await FilePicker.saveFile(
        fileName:
            '$pageName ${DateTime.now().toString().replaceAll(RegExp(r'[<>:\/\\|?*"]'), '-')}.xlsx',
        bytes: Uint8List.fromList(List<int>.from(content)),
        mimeType:
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      );
    }
  }
}
