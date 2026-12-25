import 'package:ems/core/design/ems_panel.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/core/design/ems_buttons.dart';
import 'package:ems/core/design/ems_scaffold.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/providers/reprting_provider.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/strings_manager/strings_manager.dart';

class ReportingSettingsPage extends StatefulWidget {
  const ReportingSettingsPage({Key? key}) : super(key: key);

  @override
  State<ReportingSettingsPage> createState() => _ReportingSettingsPageState();
}

class _ReportingSettingsPageState extends State<ReportingSettingsPage> {
  @override
  Widget build(BuildContext context) {
    return EmsScaffold(
      title: StringsManager.report_settings.tr(),
      showFooter: false,
      body: const ReportingView(),
    );
  }
}

class ReportingView extends StatefulWidget {
  const ReportingView({Key? key}) : super(key: key);
  @override
  State<ReportingView> createState() => _ReportingViewState();
}

class _ReportingViewState extends State<ReportingView> {
  TextEditingController titleController = TextEditingController();
  static const defaultPadding = 16.0;
  int _value = 0;
  @override
  Widget build(BuildContext context) {
    final reporting = Provider.of<Reporting>(context, listen: false);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: EmsPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //SimpleTextField(
            // isPasswordField: false,
            // textLabel: "Report Title",
            // onChanged: (text) {
            //   print('First text field: $text');
            // },
            // ),
            /*            TextField(
              controller: titleController,
              decoration: InputDecoration(
                enabledBorder: const OutlineInputBorder(
                  borderSide: BorderSide(width: 3, color: Color(0xFF999999)),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(width: 3, color: Colors.blue),
                ),
                labelText: 'Report Title',
                hintText: 'Enter Name Here',
                prefixIcon: IconButton(
                  icon: const Icon(Icons.create_outlined),
                  onPressed: () {},
                ),
              ),
              onChanged: (text) {
                print('First text field: $text');
              },
              autofocus: false,
            ),
            SizedBox(
              height: 20.h,
            ),*/
            Text(
              StringsManager.report_company_logo.tr(),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                for (var i = 0; i < _logos.length; i++)
                  EmsEntrance(
                    index: i,
                    child: _LogoOption(
                      path: _logos[i],
                      dark: i == 0 || i == 2,
                      selected: _value == i,
                      small: Responsive.isMobile(context),
                      onTap: () => setState(() {
                        reporting.setLogo = _logos[i];
                        _value = i;
                      }),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            /*SizedBox(
              //width: 150.h,
              child: ElevatedButton(
                style: EmsButtons.solid(EmsColors.brandDeep),
                onPressed: () {},
                child: const AutoSizeText(
                  'Save Settings',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ),*/
          ],
        ),
      ),
    );
  }
}

const _logos = [
  'assets/images/eco_build_logo.png',
  'assets/images/ECOBUILD LOGO JBG.jpg',
  'assets/images/ECOBUILD_Demo_LOGO_WHITE_PNG.png',
  'assets/images/favicon.ico',
  'assets/images/logo.png',
  'assets/images/signature.png',
];

/// One logo the report can carry. White logos sit on a night tile.
class _LogoOption extends StatefulWidget {
  const _LogoOption({
    required this.path,
    required this.dark,
    required this.selected,
    required this.small,
    required this.onTap,
  });

  final String path;
  final bool dark;
  final bool selected;
  final bool small;
  final VoidCallback onTap;

  @override
  State<_LogoOption> createState() => _LogoOptionState();
}

class _LogoOptionState extends State<_LogoOption> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final sel = widget.selected;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Pressable(
        onTap: widget.onTap,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            AnimatedContainer(
              duration: EmsMotion.base,
              curve: EmsMotion.settle,
              height: widget.small ? 70 : 120,
              width: widget.small ? 150 : 280,
              padding: const EdgeInsets.all(18),
              transform: Matrix4.translationValues(
                0,
                _hover && !sel ? -3 : 0,
                0,
              ),
              decoration: BoxDecoration(
                color: widget.dark ? EmsColors.night : EmsColors.surface,
                borderRadius: BorderRadius.circular(EmsRadius.lg),
                border: Border.all(
                  color: sel
                      ? EmsColors.brand
                      : (_hover ? EmsColors.lineStrong : EmsColors.line),
                  width: sel ? 2.4 : 1,
                ),
                boxShadow: sel || _hover ? EmsShadows.lifted : EmsShadows.card,
              ),
              child: Image.asset(widget.path, fit: BoxFit.contain),
            ),
            PositionedDirectional(
              top: -8,
              end: -8,
              child: AnimatedScale(
                scale: sel ? 1 : 0,
                duration: EmsMotion.base,
                curve: EmsMotion.pop,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: EmsColors.brand,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
