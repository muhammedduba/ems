import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/shared_widgets/simple_text_field.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/strings_manager/strings_manager.dart';

class DefaultIpButton extends StatefulWidget {
  const DefaultIpButton({required this.viewContext});
  final BuildContext viewContext;
  @override
  State<DefaultIpButton> createState() => _DefaultIpButtonState();
}

class _DefaultIpButtonState extends State<DefaultIpButton> {
  late TextEditingController defaultIPController;
  void setParametersFromJson() {}

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    defaultIPController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        _showDialog();
      },
      child:  Text(
        StringsManager.change_default_ip.tr(),
        style: TextStyle(
            color: Colors.white, fontWeight: FontWeight.w500, fontSize: 16.0),
      ),
    );
  }

  void _showDialog() {
    showGeneralDialog(
      barrierLabel: "Label",
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 700),
      context: widget.viewContext,
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.center,
          child: Container(
            height: 200,
            width: 350,
            // padding: const EdgeInsets.all(30),
            child: SizedBox.expand(child: StatefulBuilder(
              builder: (context, setState) {
                return Flex(
                  direction: Axis.vertical,
                  children: [
                    const SizedBox(
                      height: 30,
                    ),
                    Flexible(
                      flex: 3,
                      fit: FlexFit.loose,
                      child: Material(
                        color: Colors.transparent,
                        child: SizedBox(
                          width: 250,
                          //height: 50,
                          child: SimpleTextField(
                            textEditingController: defaultIPController,
                            isPasswordField: false,
                            //validator: requiredValidator,
                            textLabel: StringsManager.default_ip.tr(),
                            hint: '0.0.0.0',
                            // validator: passwordValidator,
                            color: AppColors.appBarColor,
                            onChanged: (value) {
                              setState(() {});
                            },
                          ),
                        ),
                      ),
                    ),
                    //AbsordPointer
                    Flexible(
                      flex: 2,
                      fit: FlexFit.tight,
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            ElevatedButton(
                              style: ButtonStyle(
                                backgroundColor:
                                    MaterialStateProperty.all(Colors.blue),
                              ),
                              child:  Padding(
                                padding:const EdgeInsets.all(8.0),
                                child: Text(StringsManager.cancel.tr(),
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 14)),
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                            ElevatedButton(
                              /*  style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all(Colors.blue)),*/
                              child:  Padding(
                                padding:const EdgeInsets.all(8.0),
                                child: Text(StringsManager.apply.tr(),
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 14)),
                              ),
                              onPressed: () async {
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            )),
            margin: const EdgeInsets.only(bottom: 50, left: 12, right: 12),
            decoration: BoxDecoration(
              color: const Color(0xffeceaea),
              borderRadius: BorderRadius.circular(20),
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
}
