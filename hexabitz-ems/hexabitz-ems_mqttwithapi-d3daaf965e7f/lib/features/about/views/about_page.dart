import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_scaffold.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const cards = [
      _PartnerCard(
        logo: "assets/icons/ecobuild.png",
        label: "Eco-build.net",
        url: "http://eco-build.net/",
        tone: Color(0xFF7DB52B),
      ),
      _PartnerCard(
        logo: "assets/icons/hexabitz.png",
        label: "Hexabitz.com",
        url: "https://hexabitz.com/",
        tone: Color(0xFFF2A23A),
      ),
    ];
    return EmsScaffold(
      title: StringsManager.about.tr(),
      showFooter: false,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 28,
            runSpacing: 28,
            children: [
              for (var i = 0; i < cards.length; i++)
                EmsEntrance(
                  index: i * 2,
                  offset: const Offset(0, 24),
                  scale: 0.96,
                  child: cards[i],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PartnerCard extends StatefulWidget {
  const _PartnerCard({
    required this.logo,
    required this.label,
    required this.url,
    required this.tone,
  });

  final String logo;
  final String label;
  final String url;
  final Color tone;

  @override
  State<_PartnerCard> createState() => _PartnerCardState();
}

class _PartnerCardState extends State<_PartnerCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Pressable(
        onTap: () => launchUrl(Uri.parse(widget.url)),
        child: AnimatedContainer(
          duration: EmsMotion.slow,
          curve: EmsMotion.settle,
          width: 420,
          padding: const EdgeInsets.fromLTRB(28, 36, 28, 24),
          transform: Matrix4.translationValues(0, _hover ? -6 : 0, 0),
          decoration: BoxDecoration(
            color: EmsColors.surface,
            borderRadius: BorderRadius.circular(EmsRadius.xl),
            border: Border.all(
                color: _hover
                    ? widget.tone.withValues(alpha: .45)
                    : EmsColors.line),
            boxShadow: _hover ? EmsShadows.lifted : EmsShadows.card,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                widget.tone.withValues(alpha: _hover ? .10 : .05),
                EmsColors.surface,
              ],
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedScale(
                scale: _hover ? 1.04 : 1,
                duration: EmsMotion.slow,
                curve: EmsMotion.settle,
                child: Image.asset(widget.logo, height: 96, fit: BoxFit.contain),
              ),
              const SizedBox(height: 28),
              AnimatedContainer(
                duration: EmsMotion.base,
                curve: EmsMotion.settle,
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: _hover
                      ? widget.tone
                      : widget.tone.withValues(alpha: .12),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.label,
                      style: TextStyle(
                        fontFamily: 'CAIRO',
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: _hover ? Colors.white : EmsColors.ink,
                      ),
                    ),
                    const SizedBox(width: 8),
                    AnimatedSlide(
                      offset: Offset(_hover ? .25 : 0, 0),
                      duration: EmsMotion.base,
                      curve: EmsMotion.settle,
                      child: Icon(Icons.north_east_rounded,
                          size: 18,
                          color: _hover ? Colors.white : EmsColors.inkSoft),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
