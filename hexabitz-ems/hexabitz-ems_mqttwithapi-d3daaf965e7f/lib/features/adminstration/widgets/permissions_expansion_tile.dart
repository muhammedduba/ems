import 'package:ems/core/design/ems_tokens.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/features/adminstration/bloc/permission_bloc/permission_bloc.dart';
import 'package:ems/features/adminstration/models/permissions_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/strings_manager/strings_manager.dart';

class PermissionsExpansionTile extends StatefulWidget {
  const PermissionsExpansionTile({
    Key? key,
    required this.leading,
    required this.title,
    required this.roleModel,
  }) : super(key: key);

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
        .map(
          (e) => Padding(
            padding: EdgeInsetsDirectional.only(
              start: Responsive.isMobile(context) ? 10 : 56,
              end: 12,
              bottom: 6,
            ),
            child: ExpansionTile(
              backgroundColor: EmsColors.surface,
              collapsedBackgroundColor: EmsColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(EmsRadius.md),
                side: const BorderSide(color: EmsColors.line),
              ),
              collapsedShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(EmsRadius.md),
                side: const BorderSide(color: EmsColors.line),
              ),
              title: Text(
                (e.contentName ?? '') + ':',
                style: const TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.w700,
                  color: EmsColors.ink,
                ),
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
                          child: Text(StringsManager.save.tr()),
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
                                      canView:
                                          permissionsValue[widget
                                              .roleModel
                                              .contents!
                                              .indexOf(e)][0],
                                      canAdd:
                                          permissionsValue[widget
                                              .roleModel
                                              .contents!
                                              .indexOf(e)][1],
                                      canEdit:
                                          permissionsValue[widget
                                              .roleModel
                                              .contents!
                                              .indexOf(e)][2],
                                      canDownload:
                                          permissionsValue[widget
                                              .roleModel
                                              .contents!
                                              .indexOf(e)][3],
                                      canDelete:
                                          permissionsValue[widget
                                              .roleModel
                                              .contents!
                                              .indexOf(e)][4],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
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
                  permissionsValue[widget.roleModel.contents!.indexOf(
                    content,
                  )][0],
              activeColor: EmsColors.brandDeep,
              onChanged: (value) {
                setState(() {
                  permissionsValue[widget.roleModel.contents!.indexOf(
                        content,
                      )][0] =
                      value!;
                });
              },
            ),
            Text(
              StringsManager.view.tr(),
              style: const TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.w600,
                color: EmsColors.inkSoft,
              ),
            ),
            const VerticalDivider(color: EmsColors.line),
          ],
        ),
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            value:
                permissionsValue[widget.roleModel.contents!.indexOf(
                  content,
                )][1],
            activeColor: EmsColors.brandDeep,
            onChanged: (value) {
              setState(() {
                permissionsValue[widget.roleModel.contents!.indexOf(
                      content,
                    )][1] =
                    value!;
              });
            },
          ),
          Text(
            StringsManager.add.tr(),
            style: const TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.w600,
              color: EmsColors.inkSoft,
            ),
          ),
          const VerticalDivider(color: EmsColors.line),
        ],
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            value:
                permissionsValue[widget.roleModel.contents!.indexOf(
                  content,
                )][2],
            activeColor: EmsColors.brandDeep,
            onChanged: (value) {
              setState(() {
                permissionsValue[widget.roleModel.contents!.indexOf(
                      content,
                    )][2] =
                    value!;
              });
            },
          ),
          Text(
            StringsManager.edit.tr(),
            style: const TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.w600,
              color: EmsColors.inkSoft,
            ),
          ),
          const VerticalDivider(color: EmsColors.line),
        ],
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            value:
                permissionsValue[widget.roleModel.contents!.indexOf(
                  content,
                )][3],
            activeColor: EmsColors.brandDeep,
            onChanged: (value) {
              setState(() {
                permissionsValue[widget.roleModel.contents!.indexOf(
                      content,
                    )][3] =
                    value!;
              });
            },
          ),
          Text(
            StringsManager.download.tr(),
            style: const TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.w600,
              color: EmsColors.inkSoft,
            ),
          ),
          const VerticalDivider(color: EmsColors.line),
        ],
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            value:
                permissionsValue[widget.roleModel.contents!.indexOf(
                  content,
                )][4],
            activeColor: EmsColors.brandDeep,
            onChanged: (value) {
              setState(() {
                permissionsValue[widget.roleModel.contents!.indexOf(
                      content,
                    )][4] =
                    value!;
              });
            },
          ),
          Text(
            StringsManager.delete.tr(),
            style: const TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.w600,
              color: EmsColors.inkSoft,
            ),
          ),
          const VerticalDivider(color: EmsColors.line),
        ],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: EmsColors.surfaceSunk,
        borderRadius: BorderRadius.circular(EmsRadius.lg),
        border: Border.all(color: EmsColors.line),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: ExpansionTile(
          shape: const RoundedRectangleBorder(side: BorderSide.none),
          collapsedShape: const RoundedRectangleBorder(side: BorderSide.none),
          leading: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: EmsColors.brand.withValues(alpha: .12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconTheme(
              data: const IconThemeData(color: EmsColors.brandDeep, size: 20),
              child: widget.leading,
            ),
          ),
          title: Text(
            widget.title,
            style: const TextStyle(
              fontFamily: 'CAIRO',
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: EmsColors.ink,
            ),
          ),
          childrenPadding: const EdgeInsets.only(bottom: 8),
          children: permissionsRows(),
        ),
      ),
    );
  }
}
