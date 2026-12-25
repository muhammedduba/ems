import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/adminstration/bloc/permission_bloc/permission_bloc.dart';
import 'package:ems/features/adminstration/models/permissions_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/strings_manager/strings_manager.dart';

class PermissionsExpansionTile extends StatefulWidget {
  const PermissionsExpansionTile(
      {Key? key,
      required this.leading,
      required this.title,
      required this.roleModel})
      : super(key: key);

  final Widget leading;
  final String title;
  final RoleModel roleModel;

  @override
  State<PermissionsExpansionTile> createState() =>
      _PermissionsExpansionTileState();
}

class _PermissionsExpansionTileState extends State<PermissionsExpansionTile> {
  List<String> permissions = ['View', 'Add', 'Edit', 'Download', 'Delete'];
  List<List<bool>> permissionsValue = [];

  @override
  void initState() {
    for (var element in widget.roleModel.contents!) {
      permissionsValue.add([
        element.canView ?? false,
        element.canAdd ?? false,
        element.canEdit ?? false,
        element.canDownload ?? false,
        element.canDelete ?? false,
      ]);
    }

    super.initState();
  }

  List<Widget> permissionsRows() {
    return widget.roleModel.contents!
        .map((e) => Padding(
              padding:
                  EdgeInsets.only(left: Responsive.isMobile(context) ? 10 : 70),
              child: ExpansionTile(
                  title: Text(
                    (e.contentName ?? '') + ':',
                    style: const TextStyle(
                        fontSize: 20.0, fontWeight: FontWeight.w500),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          ...permissionsChekBoxes(e),
                          // const Expanded(child: SizedBox()),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ElevatedButton(
                              child:  Text(
                                StringsManager.save.tr(),
                                style: TextStyle(
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w500),
                              ),
                              onPressed: () {
                                BlocProvider.of<PermissionBloc>(context).add(
                                    SetPermissionsData(
                                        roleModel: RoleModel(
                                            roleId: widget.roleModel.roleId,
                                            roleName: widget.roleModel.roleName,
                                            contents: [
                                      Content(
                                        content: e.content,
                                        contentName: e.contentName,
                                        canView: permissionsValue[widget
                                            .roleModel.contents!
                                            .indexOf(e)][0],
                                        canAdd: permissionsValue[widget
                                            .roleModel.contents!
                                            .indexOf(e)][1],
                                        canEdit: permissionsValue[widget
                                            .roleModel.contents!
                                            .indexOf(e)][2],
                                        canDownload: permissionsValue[widget
                                            .roleModel.contents!
                                            .indexOf(e)][3],
                                        canDelete: permissionsValue[widget
                                            .roleModel.contents!
                                            .indexOf(e)][4],
                                      )
                                    ])));
                              },
                            ),
                          )
                        ],
                      ),
                    ),
                  ]),
            ))
        .toList();
  }

  List<Widget> permissionsChekBoxes(Content content) {
    return [
      SizedBox(
        width: Responsive.isMobile(context) ? 100 : 85,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Checkbox(
              value:
                  permissionsValue[widget.roleModel.contents!.indexOf(content)]
                      [0],
              activeColor: Colors.lightBlue[800],
              side: const BorderSide(color: Colors.black),
              onChanged: (value) {
                setState(() {
                  permissionsValue[widget.roleModel.contents!.indexOf(content)]
                      [0] = value!;
                });
              },
            ),
             Text(
              StringsManager.view.tr(),
              style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500),
            ),
            const VerticalDivider(
              color: Colors.black54,
            )
          ],
        ),
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            value: permissionsValue[widget.roleModel.contents!.indexOf(content)]
                [1],
            activeColor: Colors.lightBlue[800],
            side: const BorderSide(color: Colors.black),
            onChanged: (value) {
              setState(() {
                permissionsValue[widget.roleModel.contents!.indexOf(content)]
                    [1] = value!;
              });
            },
          ),
           Text(
             StringsManager.add.tr(),
            style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500),
          ),
          const VerticalDivider(
            color: Colors.black54,
          )
        ],
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            value: permissionsValue[widget.roleModel.contents!.indexOf(content)]
                [2],
            activeColor: Colors.lightBlue[800],
            side: const BorderSide(color: Colors.black),
            onChanged: (value) {
              setState(() {
                permissionsValue[widget.roleModel.contents!.indexOf(content)]
                    [2] = value!;
              });
            },
          ),
           Text(
             StringsManager.edit.tr(),
            style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500),
          ),
          const VerticalDivider(
            color: Colors.black54,
          )
        ],
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            value: permissionsValue[widget.roleModel.contents!.indexOf(content)]
                [3],
            activeColor: Colors.lightBlue[800],
            side: const BorderSide(color: Colors.black),
            onChanged: (value) {
              setState(() {
                permissionsValue[widget.roleModel.contents!.indexOf(content)]
                    [3] = value!;
              });
            },
          ),
           Text(
            StringsManager.download.tr(),
            style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500),
          ),
          const VerticalDivider(
            color: Colors.black54,
          )
        ],
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            value: permissionsValue[widget.roleModel.contents!.indexOf(content)]
                [4],
            activeColor: Colors.lightBlue[800],
            side: const BorderSide(color: Colors.black),
            onChanged: (value) {
              setState(() {
                permissionsValue[widget.roleModel.contents!.indexOf(content)]
                    [4] = value!;
              });
            },
          ),
           Text(
            StringsManager.delete.tr(),
            style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500),
          ),
          const VerticalDivider(
            color: Colors.black54,
          )
        ],
      )
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.blue[50],
          borderRadius: const BorderRadius.all(
            Radius.circular(5),
          ),
          border: Border.all(
            color: Colors.black26,
          ),
        ),
        child: ExpansionTile(
            leading: widget.leading,
            title: Text(widget.title),
            //childrenPadding: EdgeInsets.only(left: 25),
            children: permissionsRows()
            //[
            // Row(
            //   children: permissionsChekboxes(),
            // )
            //]
            ),
      ),
    );
  }
}
