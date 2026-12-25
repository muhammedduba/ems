import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.about.tr(),
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .apply(color: AppColors.white),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              children: [
                Image.asset(
                  "assets/icons/ecobuild.png",
                  width: 500,
                  height: 100,
                ),
                const SizedBox(
                  width: 16,
                ),
                RichText(
                  text: TextSpan(
                    text: "Eco-build.net",
                    style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap =
                          () => launchUrl(Uri.parse("http://eco-build.net/")),
                  ),
                ),
              ],
            ),
            const SizedBox(
              width: 100,
            ),
            Column(
              children: [
                Image.asset(
                  "assets/icons/hexabitz.png",
                  width: 500,
                  height: 100,
                ),
                const SizedBox(
                  width: 16,
                ),
                RichText(
                  text: TextSpan(
                    text: "Hexabitz.com",
                    style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap =
                          () => launchUrl(Uri.parse("https://hexabitz.com/")),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
