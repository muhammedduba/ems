import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/core/providers/reprting_provider.dart';
import 'package:ems/core/routes/routes.dart';
import 'package:ems/core/settings/app_settings.dart';
import 'package:ems/features/adminstration/bloc/permission_bloc/permission_bloc.dart';
import 'package:ems/features/splash_screen/blocs/splash_screen_bloc.dart';
import 'package:material_ui/material_ui.dart';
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
                backgroundColor: EmsColors.night,
                body: Stack(
                  fit: StackFit.expand,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 1.12, end: 1.0),
                      duration: const Duration(milliseconds: 2400),
                      curve: EmsMotion.settle,
                      builder: (context, scale, child) =>
                          Transform.scale(scale: scale, child: child),
                      child: Image.asset("assets/images/slide1.jpg",
                          fit: BoxFit.cover),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          radius: 1.1,
                          colors: [
                            EmsColors.night.withValues(alpha: 0.55),
                            EmsColors.night.withValues(alpha: 0.9),
                          ],
                        ),
                      ),
                    ),
                    Center(
                      child: EmsEntrance(
                        delay: const Duration(milliseconds: 150),
                        duration: const Duration(milliseconds: 900),
                        offset: const Offset(0, 28),
                        scale: 0.9,
                        child: Padding(
                          padding: const EdgeInsets.all(30),
                          child: SvgPicture.asset(
                            'assets/images/svg/eco_build_Logo.svg',
                            colorFilter: const ColorFilter.mode(
                                Colors.white, BlendMode.srcIn),
                            height: 160,
                            width: 200,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ));
        },
      ),
    );
  }
}
