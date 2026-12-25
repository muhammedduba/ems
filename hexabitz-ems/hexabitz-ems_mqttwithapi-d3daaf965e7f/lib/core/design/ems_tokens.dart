import 'package:material_ui/material_ui.dart';

/// Design tokens for the EMS dashboard ("calm control room" look).
class EmsColors {
  EmsColors._();

  // Brand
  static const Color brand = Color(0xFF0AB4E4);
  static const Color brandDeep = Color(0xFF0785B0);
  static const Color brandSoft = Color(0xFFE3F6FC);
  static const Color indigo = Color(0xFF5468E8);

  // Neutrals
  static const Color canvas = Color(0xFFF3F5F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceSunk = Color(0xFFF7F9FB);
  static const Color surfaceHover = Color(0xFFF0F4F8);
  static const Color line = Color(0xFFE5E9EF);
  static const Color lineStrong = Color(0xFFD5DBE3);
  static const Color ink = Color(0xFF0F1A2A);
  static const Color inkSoft = Color(0xFF3A4657);
  static const Color muted = Color(0xFF7B8798);
  static const Color faint = Color(0xFFA9B3C1);

  // Sidebar
  static const Color night = Color(0xFF0C1726);
  static const Color nightRaised = Color(0xFF14233A);
  static const Color nightLine = Color(0xFF1E3049);
  static const Color nightText = Color(0xFFC4D1E0);
  static const Color nightMuted = Color(0xFF7D90A8);

  // Status
  static const Color success = Color(0xFF16A36A);
  static const Color successSoft = Color(0xFFE3F6EE);
  static const Color warning = Color(0xFFF29A1F);
  static const Color warningSoft = Color(0xFFFEF2E0);
  static const Color danger = Color(0xFFE5484D);
  static const Color dangerSoft = Color(0xFFFDE8E8);

  // Utilities (keep the meaning of the old dashboard colors)
  static const Color buildings = Color(0xFFF2A23A);
  static const Color electricity = Color(0xFF17B57B);
  static const Color water = Color(0xFF1AB2E8);
  static const Color gas = Color(0xFFEE6B57);
}

class EmsRadius {
  EmsRadius._();
  static const double xs = 8;
  static const double sm = 10;
  static const double md = 14;
  static const double lg = 18;
  static const double xl = 24;

  static BorderRadius get card => BorderRadius.circular(lg);
  static BorderRadius get field => BorderRadius.circular(sm);
}

class EmsShadows {
  EmsShadows._();
  static const List<BoxShadow> card = [
    BoxShadow(color: Color(0x0A0F1A2A), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x0D0F1A2A), blurRadius: 24, offset: Offset(0, 8)),
  ];
  static const List<BoxShadow> lifted = [
    BoxShadow(color: Color(0x0F0F1A2A), blurRadius: 4, offset: Offset(0, 2)),
    BoxShadow(color: Color(0x1A0F1A2A), blurRadius: 40, offset: Offset(0, 18)),
  ];
  static const List<BoxShadow> dialog = [
    BoxShadow(color: Color(0x290F1A2A), blurRadius: 60, offset: Offset(0, 24)),
  ];
}

class EmsBreakpoints {
  EmsBreakpoints._();

  /// From this width the side menu stays open beside the content.
  static const double sidebar = 1100;
  static const double compact = 700;

  static bool wide(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= sidebar;
  static bool compactWidth(BuildContext context) =>
      MediaQuery.sizeOf(context).width < compact;
}
