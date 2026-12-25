import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showEditRowOverlay(BuildContext ctx, String pageName, int rowIndex,
    Function edit, Function reset, Function delete) async {
  showGeneralDialog(
    barrierLabel: "Label",
    barrierDismissible: true,
    barrierColor: Colors.black.withOpacity(0.5),
    transitionDuration: const Duration(milliseconds: 400),
    context: ctx,
    pageBuilder: (context, anim1, anim2) {
      return Material(
        color: Colors.transparent,
        child: Align(
          alignment: Alignment.center,
          child: Container(
            height: pageName == 'Interface' ? 200.h : 150.h,
            width: 200.w,
            child: Column(
              children: [
                SizedBox(
                  height: 40.h,
                  child: DecoratedBox(
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Edit',
                            style: TextStyle(
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                          IconButton(
                            splashRadius: 20.0,
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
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
                )
              ],
            ),
            margin: const EdgeInsets.only(bottom: 50, left: 12, right: 12),
            decoration: BoxDecoration(
              color: const Color(0xfff1f1f1),
              border: Border.all(color: Colors.black54, width: 2.0),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, anim1, anim2, child) {
      return SlideTransition(
        position: Tween(begin: const Offset(0, -1), end: const Offset(0, 0))
            .animate(anim1),
        child: child,
      );
    },
  );
}
