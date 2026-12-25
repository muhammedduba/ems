import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/routes/routes.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/shared_widgets/error_widget.dart';
import 'package:ems/core/shared_widgets/loader.dart';
import 'package:ems/core/shared_widgets/simaple_images_viewer.dart';
import 'package:ems/core/shared_widgets/simple_button.dart';
import 'package:ems/core/shared_widgets/simple_text_field.dart';
import 'package:ems/core/theme/app_colors.dart';
import 'package:ems/core/ui_helpers/responsive.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/account/blocs/account_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:form_field_validator/form_field_validator.dart';

import '../../../core/strings_manager/strings_manager.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({Key? key}) : super(key: key);
  @override
  _SignInPageState createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController serverIPController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  final passwordValidator = MultiValidator([
    RequiredValidator(errorText: StringsManager.password_is_required.tr()),
    MinLengthValidator(6,
        errorText: StringsManager.password_must_be_at_least_6_digits_long.tr())
  ]);

  @override
  void initState() {
    String url = ApiUrls.BASE_URL.split('/api').first;
    serverIPController.text = url;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    return Scaffold(
      body: BlocProvider(
        create: (context) => AccountBloc(),
        child: Builder(
          builder: (context) {
            return BlocListener(
              bloc: BlocProvider.of<AccountBloc>(context),
              listener: (context, state) {
                if (state is AccountLoaded) {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                      AppRoutes.SPLASH_SCREEN_ROUTE,
                      (Route<dynamic> route) => false);
                  // Navigator.of(context)
                  //     .pushReplacementNamed(AppRoutes.DASHBOARD_PAGE);
                }
              },
              child: Form(
                key: _formKey,
                child: Center(
                  child: SizedBox(
                      child: Stack(
                    children: [
                      const SizedBox(
                        width: double.infinity,
                        height: double.infinity,
                        child: SimpleImagesViewer(imagesSource: [
                          "assets/images/slide1.jpg",
                          "assets/images/slide2.jpg",
                          "assets/images/slide3.jpg"
                        ], duration: Duration(seconds: 10)),
                      ),
                      Center(
                        child: Container(
                          width: Responsive.isMobile(context) ? 300.w : 600,
                          decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.9)),
                          child: ListView(
                            shrinkWrap: true,
                            padding: const EdgeInsets.all(40),
                            physics: const BouncingScrollPhysics(),
                            children: [
                              SizedBox(
                                height: 20.h,
                              ),
                              SvgPicture.asset(
                                'assets/images/svg/eco_build_Logo.svg',
                                color: const Color.fromARGB(255, 240, 255, 250),
                                height: 80.h,
                                width: 140.w,
                              ),
/*                              Image.asset(
                                'assets/images/eco_build_logo.png',
                                height: 80.h,
                                width: 140.w,
                              ),*/
                              SizedBox(
                                height: 10.h,
                              ),
                              Text(StringsManager.welcome_to_ecoBuild.tr(),
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyText1!
                                      .apply(
                                          color: AppColors.darkYellow,
                                          fontSizeDelta: -2)
                                      .copyWith(fontWeight: FontWeight.bold)),
                              SimpleTextField(
                                textEditingController: userNameController,
                                validator: RequiredValidator(
                                    errorText: StringsManager
                                        .username_is_required
                                        .tr()),
                                isPasswordField: false,
                                textLabel: StringsManager.username.tr(),
                                onChanged: (value) {
                                  setState(() {});
                                },
                                icon: Icon(
                                  Icons.person,
                                  color: AppColors.white,
                                ),
                              ),
                              SimpleTextField(
                                textEditingController: passwordController,
                                isPasswordField: true,
                                textLabel: StringsManager.password.tr(),
                                validator: passwordValidator,
                                onChanged: (value) {
                                  setState(() {});
                                },
                                icon: Icon(Icons.lock, color: AppColors.white),
                              ),
                              SizedBox(
                                height: 40.h,
                              ),
                              BlocBuilder(
                                bloc: BlocProvider.of<AccountBloc>(context),
                                builder: (context, state) {
                                  if (state is AccountLoading) {
                                    return const LoaderWidget();
                                  } else if (state is AccountLoadError) {
                                    return ListView(
                                      shrinkWrap: true,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 8),
                                          child: SimpleErrorWidget(
                                            type: state.error.errorType,
                                            body: state.error.msg,
                                            backgroundColor: Colors.transparent,
                                            textColor: Colors.redAccent,
                                            canClose: false,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: SimpleButton(
                                            onPressed: ((userNameController
                                                        .text.isNotEmpty) &&
                                                    (passwordController
                                                        .text.isNotEmpty))
                                                ? () {
                                                    if (_formKey.currentState!
                                                        .validate()) {
                                                      BlocProvider.of<
                                                                  AccountBloc>(
                                                              context)
                                                          .add(SignIn(
                                                              userName:
                                                                  userNameController
                                                                      .text,
                                                              password:
                                                                  passwordController
                                                                      .text));
                                                    } else {}
                                                  }
                                                : null,
                                            title: StringsManager.login.tr(),
                                          ),
                                        )
                                      ],
                                    );
                                  } else {
                                    return Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: SimpleButton(
                                        onPressed: ((userNameController
                                                    .text.isNotEmpty) &&
                                                (passwordController
                                                    .text.isNotEmpty))
                                            ? () {
                                                if (_formKey.currentState!
                                                    .validate()) {
                                                  BlocProvider.of<AccountBloc>(
                                                          context)
                                                      .add(
                                                    SignIn(
                                                      userName:
                                                          userNameController
                                                              .text,
                                                      password:
                                                          passwordController
                                                              .text,
                                                    ),
                                                  );
                                                } else {}
                                              }
                                            : null,
                                        title: StringsManager.login.tr(),
                                      ),
                                    );
                                  }
                                },
                              ),
                              SizedBox(
                                height: 40.h,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment(
                            Responsive.isMobile(context) ? 0.9 : 0.97, 1),
                        child: SizedBox(
                          width: 20,
                          child: IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () {
                              _showDialog();
                            },
                          ),
                        ),
                      )
                    ],
                  )),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _showDialog() {
    showGeneralDialog(
      barrierLabel: "Label",
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 700),
      context: context,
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
                            textEditingController: serverIPController,
                            isPasswordField: false,
                            //validator: requiredValidator,
                            textLabel: StringsManager.serverIp.tr(),
                            hint: 'https://localhost:5000',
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
                              child: Padding(
                                padding: EdgeInsets.all(8.0),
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
                              child: Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(StringsManager.apply.tr(),
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 14)),
                              ),
                              onPressed: () async {
                                if (serverIPController.text.isNotEmpty) {
                                  ApiUrls.BASE_URL =
                                      serverIPController.text + '/api/';
                                  await StorageService().write(
                                      "URL", serverIPController.text + '/api/');
                                }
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
              borderRadius: BorderRadius.circular(40),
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
