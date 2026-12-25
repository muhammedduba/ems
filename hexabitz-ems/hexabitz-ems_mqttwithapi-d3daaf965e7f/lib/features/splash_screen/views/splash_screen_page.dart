import 'package:animate_do/animate_do.dart';
import 'package:ems/core/providers/reprting_provider.dart';
import 'package:ems/core/routes/routes.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/features/adminstration/bloc/permission_bloc/permission_bloc.dart';
import 'package:ems/features/splash_screen/blocs/splash_screen_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashScreenBloc()..add(FetchSplashScreenData()),
      child: Builder(
        builder: (context) {
          return BlocListener<SplashScreenBloc, SplashScreenState>(
              bloc: BlocProvider.of<SplashScreenBloc>(context),
              listener: (context, state) async {
                if (state is SplashScreenLoaded) {
                  if (state.token!.isNotEmpty) {
                    final reporting =
                        Provider.of<Reporting>(context, listen: false);
                    reporting.setUserName =
                        AppSettings.clientModel?.username ?? "User";
                    BlocProvider.of<PermissionBloc>(context)
                        .add(FetchPermissionsData());
                    Navigator.of(context)
                        .pushReplacementNamed(AppRoutes.DASHBOARD_PAGE);
                  } else {
                    Navigator.of(context)
                        .pushReplacementNamed(AppRoutes.SIGN_IN_PAGE);
                  }
                }
              },
              child: Scaffold(
                  body: Container(
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                        image: AssetImage("assets/images/slide1.jpg"),
                        fit: BoxFit.cover,
                      )),
                      child: Center(
                        child: SlideInUp(
                          duration: const Duration(milliseconds: 500),
                          child: Container(
                            margin: const EdgeInsets.only(
                                top: 100, bottom: 30, left: 30, right: 30),
                            child: SvgPicture.asset(
                              'assets/images/svg/eco_build_Logo.svg',
                              color: const Color.fromARGB(255, 255, 255, 255),
                              height: 200,
                              width: 200,
                            ), /* Image.asset(
                              "assets/images/eco_build_logo.png",
                              scale: 3,
                            ),*/
                          ),
                        ),
                      ))));
        },
      ),
    );
  }
}
