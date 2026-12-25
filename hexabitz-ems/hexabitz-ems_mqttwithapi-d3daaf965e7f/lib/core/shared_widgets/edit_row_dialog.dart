import 'package:ems/core/design/ems_dialog.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showEditRowOverlay(BuildContext ctx, String pageName, int rowIndex,
    Function edit, Function reset, Function delete) async {
  showEmsFormDialog(
    ctx,
    title: 'Edit',
    width: 560,
    builder: (context) => Expanded(
                  child: SizedBox(
                    child: DecoratedBox(
                      decoration: BoxDecoration(color: Colors.white),
                      child: Column(
                        children: [
                          ListTile(
                            leading: AutoSizeText(
                              'Edit $pageName:',
                              style: const TextStyle(
                                  fontSize: 18.0, fontWeight: FontWeight.w600),
                            ),
                            trailing: ElevatedButton(
                                onPressed: () {
                                  edit(rowIndex);
                                },
                                style: ButtonStyle(
                                    backgroundColor:
                                        MaterialStateColor.resolveWith(
                                            (states) => Colors.green.shade600)),
                                child: const Icon(Icons.edit)),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Divider(),
                          ),
                          if (pageName == 'Interface')
                            ListTile(
                              leading: AutoSizeText(
                                'Reset $pageName:',
                                style: const TextStyle(
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.w600),
                              ),
                              trailing: ElevatedButton(
                                  onPressed: () {
                                    reset(rowIndex);
                                    Navigator.of(context).pop();
                                  },
                                  style: ButtonStyle(
                                      backgroundColor:
                                          MaterialStateColor.resolveWith(
                                              (states) =>
                                                  Colors.blue.shade600)),
                                  child: const Icon(
                                      Icons.settings_backup_restore)),
                            ),
                          if (pageName == 'Interface')
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: Divider(),
                            ),
                          ListTile(
                            leading: AutoSizeText(
                              'Delete $pageName:',
                              style: const TextStyle(
                                  fontSize: 18.0, fontWeight: FontWeight.w600),
                            ),
                            trailing: ElevatedButton(
                                onPressed: () {
                                  delete(rowIndex);
                                },
                                style: ButtonStyle(
                                    backgroundColor:
                                        MaterialStateColor.resolveWith(
                                            (states) => Colors.red.shade600)),
                                child: const Icon(Icons.delete_forever)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
  );
}
