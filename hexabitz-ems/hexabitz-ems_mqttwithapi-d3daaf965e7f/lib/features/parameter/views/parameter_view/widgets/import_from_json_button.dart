import 'dart:convert';

import 'package:cross_file/cross_file.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/features/parameter/blocs/parameter_bloc/parameter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/strings_manager/strings_manager.dart';
import '../../../../../core/ui_helpers/platform.dart';

class ImportFromJson extends StatefulWidget {
  const ImportFromJson({required this.viewContext});
  final BuildContext viewContext;
  @override
  State<ImportFromJson> createState() => _ImportFromJsonState();
}

class _ImportFromJsonState extends State<ImportFromJson> {
  Future<PlatformFile?> getPath() {
    return FilePicker.pickFile(
        allowedExtensions: ['json'], type: FileType.custom);
  }

  void setParametersFromJson(Map<String, dynamic> jsonData) {
    BlocProvider.of<ParameterBloc>(widget.viewContext)
        .add(SetParameterFromJson(parametersFromJson: jsonData));
        
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        var file = await getPath();
        if (file == null) return;
        final XFile response = CurrentPlatform.isWeb()
            ? XFile.fromData(await file.readAsBytes())
            : XFile(file.path!);
        final Map<String, dynamic> data =
            await jsonDecode(await response.readAsString());
        setParametersFromJson(data);
      },
      child:  Text(
        StringsManager.import_from_json.tr(),
        style: TextStyle(
            color: Colors.white, fontWeight: FontWeight.w500, fontSize: 16.0),
      ),
    );
  }
}
