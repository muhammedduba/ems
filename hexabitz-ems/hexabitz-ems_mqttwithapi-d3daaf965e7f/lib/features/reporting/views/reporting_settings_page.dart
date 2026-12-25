import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/providers/reprting_provider.dart';
import 'package:ems/core/shared_widgets/side_menu.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:flutter/material.dart';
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
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(
          StringsManager.report_settings.tr(),
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .apply(color: AppColors.white),
        ),
        centerTitle: true,
        // backgroundColor: secondaryColor,
      ),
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
    return Container(
        //margin: EdgeInsets.all(30),
        padding: const EdgeInsets.all(20),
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
              style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(
              height: 20,
            ),

            Wrap(
              alignment: WrapAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () => setState(() {
                      reporting.setLogo = 'assets/images/eco_build_logo.png';
                      _value = 0;
                    }),
                    child: Container(
                        height: Responsive.isMobile(context) ? 50 : 100,
                        width: Responsive.isMobile(context) ? 150 : 300,
                        //color: _value == 0 ? Colors.grey : Colors.transparent,
                        decoration: BoxDecoration(
                          // color: Colors.yellow,
                          border: Border.all(
                            color: Colors.blue,
                            width: 3,
                            style: _value == 0
                                ? BorderStyle.solid
                                : BorderStyle.none,
                          ),
                        ),
                        child: Image.asset(
                          'assets/images/eco_build_logo.png',
                        )),
                  ),
                ),
                //  const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () => setState(() {
                      reporting.setLogo = 'assets/images/ECOBUILD LOGO JBG.jpg';
                      _value = 1;
                    }),
                    child: Container(
                        height: Responsive.isMobile(context) ? 50 : 100,
                        width: Responsive.isMobile(context) ? 150 : 300,
                        decoration: BoxDecoration(
                          // color: Colors.yellow,
                          border: Border.all(
                            color: Colors.blue,
                            width: 3,
                            style: _value == 1
                                ? BorderStyle.solid
                                : BorderStyle.none,
                          ),
                        ),
                        child: Image.asset(
                          'assets/images/ECOBUILD LOGO JBG.jpg',
                        )),
                  ),
                ),
                //const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () => setState(() {
                      reporting.setLogo =
                          'assets/images/ECOBUILD_Demo_LOGO_WHITE_PNG.png';
                      _value = 2;
                    }),
                    child: Container(
                        height: Responsive.isMobile(context) ? 50 : 100,
                        width: Responsive.isMobile(context) ? 150 : 300,
                        decoration: BoxDecoration(
                          // color: Colors.yellow,
                          border: Border.all(
                            color: Colors.blue,
                            width: 3,
                            style: _value == 2
                                ? BorderStyle.solid
                                : BorderStyle.none,
                          ),
                        ),
                        child: Image.asset(
                          'assets/images/ECOBUILD_Demo_LOGO_WHITE_PNG.png',
                        )),
                  ),
                ),
                //  const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () => setState(() {
                      reporting.setLogo = 'assets/images/favicon.ico';
                      _value = 3;
                    }),
                    child: Container(
                        height: Responsive.isMobile(context) ? 50 : 100,
                        width: Responsive.isMobile(context) ? 150 : 300,
                        //color: _value == 0 ? Colors.grey : Colors.transparent,
                        decoration: BoxDecoration(
                          // color: Colors.yellow,
                          border: Border.all(
                            color: Colors.blue,
                            width: 3,
                            style: _value == 3
                                ? BorderStyle.solid
                                : BorderStyle.none,
                          ),
                        ),
                        child: Image.asset(
                          'assets/images/favicon.ico',
                        )),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () => setState(() {
                      reporting.setLogo = 'assets/images/logo.png';
                      _value = 4;
                    }),
                    child: Container(
                        height: Responsive.isMobile(context) ? 50 : 100,
                        width: Responsive.isMobile(context) ? 150 : 300,
                        //color: _value == 0 ? Colors.grey : Colors.transparent,
                        decoration: BoxDecoration(
                          // color: Colors.yellow,
                          border: Border.all(
                            color: Colors.blue,
                            width: 3,
                            style: _value == 4
                                ? BorderStyle.solid
                                : BorderStyle.none,
                          ),
                        ),
                        child: Image.asset(
                          'assets/images/logo.png',
                        )),
                  ),
                ),
                // const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                      onTap: () => setState(() {
                            reporting.setLogo = 'assets/images/signature.png';
                            _value = 5;
                          }),
                      child: SizedBox(
                        child: Container(
                            height: Responsive.isMobile(context) ? 50 : 100,
                            width: Responsive.isMobile(context) ? 150 : 300,
                            //color: _value == 0 ? Colors.grey : Colors.transparent,
                            decoration: BoxDecoration(
                              // color: Colors.yellow,
                              border: Border.all(
                                color: Colors.blue,
                                width: 3,
                                style: _value == 5
                                    ? BorderStyle.solid
                                    : BorderStyle.none,
                              ),
                            ),
                            child: Image.asset(
                              'assets/images/signature.png',
                            )),
                      )),
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            /*SizedBox(
              //width: 150.h,
              child: ElevatedButton(
                style: ButtonStyle(
                    backgroundColor: MaterialStateColor.resolveWith(
                        (states) => Colors.blue)),
                onPressed: () {},
                child: const AutoSizeText(
                  'Save Settings',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ),*/
          ],
        ));
  }
}
