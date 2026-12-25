import 'dart:convert';
import 'dart:html';

import 'package:ems/core/shared_widgets/save_exel_file/adstract_save.dart';

class SaveImpl extends BaseSave {
  @override
  void save(content, pageName) {
    final anchor = document.createElement('a') as AnchorElement
      ..href =
          "data:application/octet-stream;charset=utf-16le;base64,${base64Encode(content)}"
      ..style.display = 'none'
      ..download = "${pageName}_${DateTime.now().toString().replaceAll(RegExp(r'[<>:\/\\|?*"]'), '-')}.xlsx";
    document.body!.children.add(anchor);

// download
    anchor.click();

// cleanup
    document.body!.children.remove(anchor);
    Url.revokeObjectUrl(
        "data:application/octet-stream;charset=utf-16le;base64,${base64Encode(content)}");
    // AnchorElement(
    //     href:
    //         )
    //   ..setAttribute("${pageName}_download", "file.xlsx")
    //   ..click();
  }
}
