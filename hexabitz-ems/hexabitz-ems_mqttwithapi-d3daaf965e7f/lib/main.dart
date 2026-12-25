import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/providers/chartTheme.dart';
import 'package:ems/core/providers/reprting_provider.dart';
import 'package:ems/core/routes/router.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/theme/app_theme.dart';
import 'package:ems/core/utilities/language_manager.dart';
import 'package:ems/features/adminstration/bloc/permission_bloc/permission_bloc.dart';
import 'package:ems/features/reporting/blocs/report_bloc/report_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:provider/provider.dart';
import 'package:rebirth/rebirth.dart';
import 'package:ems/core/design/ems_nav.dart';

void main() async {
  // WidgetsFlutterBinding.ensureInitialized();

/*  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    setWindowTitle('EMS');
    // setWindowMaxSize(const Size(max_width, max_height));
       setWindowMinSize(const Size(1280, 900));
  }*/
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(EasyLocalization(
      supportedLocales: const [ARABIC_LOCAL, ENGLISH_LOCAL],
      path: ASSET_PATH_LOCALIZATION,
      child: WidgetRebirth(materialApp: MyApp())));
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  StorageService _appPrefrences = StorageService();

  @override
  void didChangeDependencies() {
    _appPrefrences.getLocale().then((locale) => {context.setLocale(locale)});
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    FlutterSmartDialog.init();
    return ScreenUtilInit(
        designSize: const Size(360, 640),
        builder: (context, child) => MultiProvider(
              providers: [
                ChangeNotifierProvider<ThemeChart>(
                  create: (ctx) => ThemeChart(),
                ),
                ChangeNotifierProvider<Reporting>(
                  create: (ctx) => Reporting(),
                ),
              ],
// ← create/init your state model
              child: MultiBlocProvider(
                providers: [
                  BlocProvider<PermissionBloc>(
                      create: (context) => PermissionBloc()),
                  BlocProvider<ReportBloc>(create: (context) => ReportBloc()),
                ],
                child: MaterialApp(
                  localizationsDelegates: [
                    ...context.localizationDelegates,
                    ...GlobalMaterialLocalizations.delegates,
                  ],
                  supportedLocales: context.supportedLocales,
                  locale: context.locale,
                  title: 'EMS',
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.mainTheme,
                  navigatorKey: EmsNav.key,
                  navigatorObservers: [
                    FlutterSmartDialog.observer,
                    EmsNav.observer,
                  ],
                  builder: FlutterSmartDialog.init(
                    builder: (context, child) =>
                        MaterialUiCompatibilityBridge(child: child!),
                  ),
                  onGenerateRoute: AppRouter.generateRoutes,
                ),
              ),
            ));
  }
}
