import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/routes/routes.dart';
import 'package:ems/core/services/api/api_urls.dart';
import 'package:ems/core/services/storage_service.dart';
import 'package:ems/core/shared_widgets/loader.dart';
import 'package:ems/core/shared_widgets/simaple_images_viewer.dart';
import 'package:ems/core/shared_widgets/simple_button.dart';
import 'package:ems/core/shared_widgets/simple_text_field.dart';
import 'package:ems/core/ui_helpers/screen_utile.dart';
import 'package:ems/features/account/blocs/account_bloc.dart';
import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:ems/core/design/ems_dialog.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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

  void _signIn(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      BlocProvider.of<AccountBloc>(context).add(
        SignIn(
          userName: userNameController.text,
          password: passwordController.text,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    getScreenSize(context);
    final wide = MediaQuery.sizeOf(context).width >= 980;
    return Scaffold(
      backgroundColor: EmsColors.night,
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
                }
              },
              child: Form(
                key: _formKey,
                child: Stack(
                  children: [
                    const Positioned.fill(
                      child: SimpleImagesViewer(imagesSource: [
                        "assets/images/slide1.jpg",
                        "assets/images/slide2.jpg",
                        "assets/images/slide3.jpg"
                      ], duration: Duration(seconds: 10)),
                    ),
                    // Soft night wash so the card and the text stay readable.
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: AlignmentDirectional.centerStart,
                            end: AlignmentDirectional.centerEnd,
                            colors: [
                              EmsColors.night.withValues(alpha: 0.82),
                              EmsColors.night.withValues(alpha: wide ? 0.35 : 0.7),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (wide)
                      PositionedDirectional(
                        start: 64,
                        bottom: 64,
                        child: EmsEntrance(
                          delay: const Duration(milliseconds: 260),
                          offset: const Offset(0, 24),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 460),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 42,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: EmsColors.brand,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                const SizedBox(height: 18),
                                Text(
                                  StringsManager.energy_management_system.tr(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayLarge
                                      ?.copyWith(
                                          color: Colors.white,
                                          fontSize: 38,
                                          height: 1.15),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    Align(
                      alignment: wide
                          ? AlignmentDirectional.centerEnd
                          : Alignment.center,
                      child: Padding(
                        padding: EdgeInsetsDirectional.only(
                            end: wide ? 72 : 0, start: wide ? 0 : 0),
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(
                              vertical: 32, horizontal: 16),
                          child: EmsEntrance(
                            delay: const Duration(milliseconds: 120),
                            offset: const Offset(0, 30),
                            scale: 0.96,
                            child: _GlassCard(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  EmsEntrance(
                                    index: 3,
                                    child: Align(
                                      alignment: AlignmentDirectional.centerStart,
                                      child: SvgPicture.asset(
                                        'assets/images/svg/eco_build_Logo.svg',
                                        colorFilter: const ColorFilter.mode(
                                            EmsColors.night, BlendMode.srcIn),
                                        height: 46,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 22),
                                  EmsEntrance(
                                    index: 4,
                                    child: Text(
                                        StringsManager.welcome_to_ecoBuild.tr(),
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(fontSize: 22)),
                                  ),
                                  const SizedBox(height: 22),
                                  EmsEntrance(
                                    index: 5,
                                    child: SimpleTextField(
                                      textEditingController: userNameController,
                                      validator: RequiredValidator(
                                          errorText: StringsManager
                                              .username_is_required
                                              .tr()),
                                      isPasswordField: false,
                                      textLabel: StringsManager.username.tr(),
                                      textInputAction: TextInputAction.next,
                                      onChanged: (value) {
                                        setState(() {});
                                      },
                                      icon: const Icon(Icons.person_outline_rounded),
                                    ),
                                  ),
                                  EmsEntrance(
                                    index: 6,
                                    child: SimpleTextField(
                                      textEditingController: passwordController,
                                      isPasswordField: true,
                                      textLabel: StringsManager.password.tr(),
                                      validator: passwordValidator,
                                      onChanged: (value) {
                                        setState(() {});
                                      },
                                      icon: const Icon(Icons.lock_outline_rounded),
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  BlocBuilder(
                                    bloc: BlocProvider.of<AccountBloc>(context),
                                    builder: (context, state) {
                                      final canSend = (userNameController
                                              .text.isNotEmpty) &&
                                          (passwordController.text.isNotEmpty);
                                      final loading = state is AccountLoading;
                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          AnimatedSize(
                                            duration: EmsMotion.base,
                                            curve: EmsMotion.settle,
                                            child: state is AccountLoadError
                                                ? EmsEntrance(
                                                    key: ValueKey(state.error.msg),
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(
                                                          bottom: 12),
                                                      child: _SignInError(
                                                        text: state.error.msg.isEmpty
                                                            ? StringsManager
                                                                .error_please_try_again
                                                                .tr()
                                                            : state.error.msg,
                                                      ),
                                                    ),
                                                  )
                                                : const SizedBox(width: double.infinity),
                                          ),
                                          EmsEntrance(
                                            index: 7,
                                            child: AnimatedSwitcher(
                                              duration: EmsMotion.base,
                                              switchInCurve: EmsMotion.settle,
                                              transitionBuilder: (c, a) =>
                                                  FadeTransition(
                                                      opacity: a,
                                                      child: ScaleTransition(
                                                          scale: Tween(
                                                                  begin: 0.94,
                                                                  end: 1.0)
                                                              .animate(a),
                                                          child: c)),
                                              child: loading
                                                  ? const SizedBox(
                                                      key: ValueKey('loading'),
                                                      height: 92,
                                                      child: LoaderWidget(),
                                                    )
                                                  : SimpleButton(
                                                      key: const ValueKey('btn'),
                                                      height: 50,
                                                      onPressed: canSend
                                                          ? () => _signIn(context)
                                                          : null,
                                                      title: StringsManager.login
                                                          .tr(),
                                                    ),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    PositionedDirectional(
                      end: 16,
                      bottom: 12,
                      child: EmsEntrance(
                        delay: const Duration(milliseconds: 600),
                        child: Tooltip(
                          message: StringsManager.serverIp.tr(),
                          child: Pressable(
                            onTap: _showDialog,
                            pressedScale: 0.88,
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.12),
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.22)),
                              ),
                              child: const Icon(Icons.add_rounded,
                                  color: Colors.white, size: 22),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _showDialog() {
    showEmsFormDialog(
      context,
      title: StringsManager.serverIp.tr(),
      width: 420,
      icon: Icons.dns_outlined,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: SimpleTextField(
                  textEditingController: serverIPController,
                  isPasswordField: false,
                  textLabel: StringsManager.serverIp.tr(),
                  hint: 'https://localhost:5000',
                  color: EmsColors.brandDeep,
                  icon: const Icon(Icons.link_rounded),
                  onChanged: (value) {
                    setState(() {});
                  },
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      child: Text(StringsManager.cancel.tr()),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      child: Text(StringsManager.apply.tr()),
                      onPressed: () async {
                        if (serverIPController.text.isNotEmpty) {
                          ApiUrls.BASE_URL = serverIPController.text + '/api/';
                          await StorageService()
                              .write("URL", serverIPController.text + '/api/');
                        }
                        if (context.mounted) Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: Container(
          width: 420,
          padding: const EdgeInsets.fromLTRB(32, 32, 32, 28),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.white.withValues(alpha: 0.6)),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x40000000), blurRadius: 60, offset: Offset(0, 30)),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _SignInError extends StatelessWidget {
  const _SignInError({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: EmsColors.dangerSoft,
        borderRadius: BorderRadius.circular(EmsRadius.sm),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline_rounded, color: EmsColors.danger, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: EmsColors.danger)),
          ),
        ],
      ),
    );
  }
}
