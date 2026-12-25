import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/credit_footer.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/loading_screen.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/adminstration/bloc/permission_bloc/permission_bloc.dart';
import 'package:ems/features/adminstration/models/permissions_model.dart';
import 'package:ems/features/adminstration/widgets/permissions_expansion_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({Key? key}) : super(key: key);

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        drawer: const SideMenu(),
        appBar: AppBar(
          backgroundColor: AppColors.appBarColor,
          title: Text(
            StringsManager.permissions.tr(),
            style: Theme.of(context)
                .textTheme
                .displayLarge!
                .apply(color: AppColors.white),
          ),
          centerTitle: true,
          // backgroundColor: secondaryColor,
        ),
        bottomSheet: const CreditFooter(),
        body: BlocProvider(
          create: (context) => PermissionBloc()..add(FetchPermissionsData()),
          child: Builder(
            builder: (context) => BlocBuilder(
              bloc: BlocProvider.of<PermissionBloc>(context),
              builder: (context, state) {
                if (state is PermissionLoading) {
                  return const LoadingScreen();
                } else if (state is PermissionLoaded) {
                  if (state.rebuildNUmber == 1) {
                    BlocProvider.of<PermissionBloc>(context)
                        .add(FetchPermissionsData());
                    return const SizedBox();
                  }
                  return PermissionsView(
                    rolesModel: state.rolesModel!,
                  );
                } else if (state is PermissionLoadError) {
                  return SimpleErrorWidget(
                    type: state.error.errorType,
                    body: state.error.msg,
                    canClose: false,
                    tryAgainFunction: () {
                      BlocProvider.of<PermissionBloc>(context)
                          .add(FetchPermissionsData());
                    },
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ));
  }
}

class PermissionsView extends StatefulWidget {
  final RolesModel rolesModel;
  const PermissionsView({Key? key, required this.rolesModel}) : super(key: key);

  @override
  State<PermissionsView> createState() => _PermissionsViewState();
}

class _PermissionsViewState extends State<PermissionsView> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Padding(
      padding:
          EdgeInsets.only(bottom: 30.h, top: 10.h, left: 10.w, right: 10.w),
      child: SizedBox(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(4), topRight: Radius.circular(4)),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: 3.0.h),
            child: SizedBox(
              child: DecoratedBox(
                decoration: const BoxDecoration(color: Colors.white),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: 8.h, horizontal: 5.w),
                      child: Text(
                        StringsManager.permissions.tr(),
                        style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.w700,
                            fontSize: 20.0),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.0.w),
                      child: const Divider(color: Colors.black26),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.0.w, vertical: 15.0.h),
                        child: Flex(
                          direction: Axis.vertical,
                          children: [
                            Flexible(
                              flex: 1,
                              child: Flex(
                                direction: Axis.horizontal,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Flexible(
                                    flex:
                                        Responsive.isMobile(context) ? 100 : 1,
                                    child: SingleChildScrollView(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: widget.rolesModel.result!
                                            .map((e) => Column(
                                                  children: [
                                                    PermissionsExpansionTile(
                                                        roleModel: e,
                                                        leading: const Icon(Icons
                                                            .admin_panel_settings_outlined),
                                                        title:
                                                            e.roleName ?? '-'),
                                                    widget.rolesModel.result!
                                                                .last !=
                                                            e
                                                        ? const Divider(
                                                            color:
                                                                Colors.black12,
                                                          )
                                                        : const SizedBox(),
                                                  ],
                                                ))
                                            .toList(),
                                      ),
                                    ),
                                  ),
                                  const Flexible(
                                    flex: 1,
                                    child: SizedBox(),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/*
const [
                                          PermissionsExpansionTile(
                                              leading: Icon(Icons
                                                  .admin_panel_settings_outlined),
                                              title: 'Admin'),
                                          Divider(
                                            color: Colors.black12,
                                          ),
                                          PermissionsExpansionTile(
                                              leading: Icon(
                                                  Icons.supervised_user_circle),
                                              title: 'Operator'),
                                          Divider(
                                            color: Colors.black12,
                                          ),
                                          PermissionsExpansionTile(
                                              leading: Icon(Icons.key),
                                              title: 'Owner'),
                                          Divider(
                                            color: Colors.black12,
                                          ),
                                          PermissionsExpansionTile(
                                              leading: Icon(Icons.home),
                                              title: 'Rental'),
                                        ]*/
