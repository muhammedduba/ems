import 'dart:convert';

import 'package:cross_file/cross_file.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/features/parameter/blocs/parameter_bloc/parameter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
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
  Future<PlatformFile> getPath() async {
    FilePickerResult? selectedDirectory = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        allowedExtensions: ['json'],
        type: FileType.custom);

    if (selectedDirectory == null) {
      // User canceled the picker
    }
    return selectedDirectory!.files[0];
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
        // Uri path = Uri.file(file.path!, windows: true);
        final XFile response = CurrentPlatform.isWeb()
            ? await XFile.fromData(file.bytes!)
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
