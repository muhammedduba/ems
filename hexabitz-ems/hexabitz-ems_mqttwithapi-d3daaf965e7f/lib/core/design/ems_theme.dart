import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import 'ems_page_route.dart';
import 'ems_tokens.dart';

class EmsTheme {
  EmsTheme._();

  static const String font = 'CAIRO';

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: EmsColors.brand,
      brightness: Brightness.light,
    ).copyWith(
      primary: EmsColors.brandDeep,
      onPrimary: Colors.white,
      primaryContainer: EmsColors.brandSoft,
      onPrimaryContainer: EmsColors.ink,
      secondary: EmsColors.indigo,
      surface: EmsColors.surface,
      onSurface: EmsColors.ink,
      onSurfaceVariant: EmsColors.muted,
      surfaceContainerLowest: EmsColors.surface,
      surfaceContainerLow: EmsColors.surfaceSunk,
      surfaceContainer: EmsColors.surfaceSunk,
      surfaceContainerHigh: EmsColors.surfaceHover,
      surfaceContainerHighest: EmsColors.canvas,
      outline: EmsColors.lineStrong,
      outlineVariant: EmsColors.line,
      error: EmsColors.danger,
    );

    TextStyle t(double size, FontWeight w, {Color c = EmsColors.ink, double h = 1.35}) =>
        TextStyle(fontFamily: font, fontSize: size, fontWeight: w, color: c, height: h);

    final text = TextTheme(
      displayLarge: t(28, FontWeight.w700, h: 1.2),
      displayMedium: t(24, FontWeight.w700, h: 1.2),
      displaySmall: t(20, FontWeight.w700, h: 1.25),
      headlineLarge: t(22, FontWeight.w700),
      headlineMedium: t(18, FontWeight.w700),
      headlineSmall: t(15, FontWeight.w700),
      titleLarge: t(15, FontWeight.w600),
      titleMedium: t(14, FontWeight.w600),
      titleSmall: t(13, FontWeight.w600, c: EmsColors.inkSoft),
      bodyLarge: t(15, FontWeight.w400),
      bodyMedium: t(14, FontWeight.w400, c: EmsColors.inkSoft),
      bodySmall: t(12, FontWeight.w400, c: EmsColors.muted),
      labelLarge: t(14, FontWeight.w600),
      labelMedium: t(12, FontWeight.w600, c: EmsColors.inkSoft),
      labelSmall: t(11, FontWeight.w600, c: EmsColors.muted),
    );

    final fieldBorder = OutlineInputBorder(
      borderRadius: EmsRadius.field,
      borderSide: const BorderSide(color: EmsColors.line),
    );

    const transitions = PageTransitionsTheme(builders: {
      TargetPlatform.android: EmsPageTransitionsBuilder(),
      TargetPlatform.iOS: EmsPageTransitionsBuilder(),
      TargetPlatform.windows: EmsPageTransitionsBuilder(),
      TargetPlatform.linux: EmsPageTransitionsBuilder(),
      TargetPlatform.macOS: EmsPageTransitionsBuilder(),
      TargetPlatform.fuchsia: EmsPageTransitionsBuilder(),
    });

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: font,
      textTheme: text,
      primaryColor: EmsColors.brand,
      scaffoldBackgroundColor: EmsColors.canvas,
      canvasColor: EmsColors.surface,
      dividerColor: EmsColors.line,
      splashFactory: InkSparkle.splashFactory,
      visualDensity: VisualDensity.standard,
      pageTransitionsTheme: transitions,
      iconTheme: const IconThemeData(color: EmsColors.inkSoft, size: 20),
      dividerTheme: const DividerThemeData(color: EmsColors.line, thickness: 1, space: 1),
      appBarTheme: AppBarTheme(
        backgroundColor: EmsColors.canvas,
        surfaceTintColor: Colors.transparent,
        foregroundColor: EmsColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: text.displaySmall,
        iconTheme: const IconThemeData(color: EmsColors.ink),
      ),
      cardTheme: CardThemeData(
        color: EmsColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: const EdgeInsets.all(4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EmsRadius.md),
          side: const BorderSide(color: EmsColors.line),
        ),
      ),
      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EmsRadius.sm)),
        titleTextStyle: text.titleMedium,
        subtitleTextStyle: text.bodySmall,
        iconColor: EmsColors.inkSoft,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: EmsColors.surfaceSunk,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        hintStyle: text.bodyMedium?.copyWith(color: EmsColors.faint),
        labelStyle: text.bodyMedium?.copyWith(color: EmsColors.muted),
        floatingLabelStyle: text.labelMedium?.copyWith(color: EmsColors.brandDeep),
        prefixIconColor: EmsColors.muted,
        suffixIconColor: EmsColors.muted,
        border: fieldBorder,
        enabledBorder: fieldBorder,
        disabledBorder: fieldBorder.copyWith(
            borderSide: const BorderSide(color: EmsColors.line)),
        focusedBorder: fieldBorder.copyWith(
            borderSide: const BorderSide(color: EmsColors.brand, width: 1.6)),
        errorBorder: fieldBorder.copyWith(
            borderSide: const BorderSide(color: EmsColors.danger)),
        focusedErrorBorder: fieldBorder.copyWith(
            borderSide: const BorderSide(color: EmsColors.danger, width: 1.6)),
        errorStyle: text.bodySmall?.copyWith(color: EmsColors.danger),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          elevation: const WidgetStatePropertyAll(0),
          backgroundColor: WidgetStateProperty.resolveWith((s) =>
              s.contains(WidgetState.disabled)
                  ? EmsColors.line
                  : EmsColors.brandDeep),
          foregroundColor: const WidgetStatePropertyAll(Colors.white),
          overlayColor: WidgetStatePropertyAll(Colors.white.withValues(alpha: 0.12)),
          padding: const WidgetStatePropertyAll(
              EdgeInsets.symmetric(horizontal: 18, vertical: 14)),
          minimumSize: const WidgetStatePropertyAll(Size(64, 44)),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(EmsRadius.sm))),
          textStyle: WidgetStatePropertyAll(text.labelLarge),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: EmsColors.brandDeep,
          minimumSize: const Size(64, 44),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EmsRadius.sm)),
          textStyle: text.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: EmsColors.ink,
          minimumSize: const Size(44, 44),
          side: const BorderSide(color: EmsColors.line),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EmsRadius.sm)),
          textStyle: text.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: EmsColors.brandDeep,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EmsRadius.sm)),
          textStyle: text.labelLarge,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: EmsColors.inkSoft,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EmsRadius.sm)),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: EmsColors.brandDeep,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        side: const BorderSide(color: EmsColors.lineStrong, width: 1.4),
        fillColor: WidgetStateProperty.resolveWith((s) =>
            s.contains(WidgetState.selected) ? EmsColors.brandDeep : Colors.transparent),
      ),
      switchTheme: SwitchThemeData(
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
        thumbColor: const WidgetStatePropertyAll(Colors.white),
        trackColor: WidgetStateProperty.resolveWith((s) =>
            s.contains(WidgetState.selected) ? EmsColors.brand : EmsColors.lineStrong),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((s) =>
            s.contains(WidgetState.selected) ? EmsColors.brandDeep : EmsColors.lineStrong),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: EmsColors.surfaceSunk,
        selectedColor: EmsColors.brandSoft,
        side: const BorderSide(color: EmsColors.line),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        labelStyle: text.labelMedium,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: EmsColors.ink,
        unselectedLabelColor: EmsColors.muted,
        labelStyle: text.titleMedium,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        indicator: BoxDecoration(
          color: EmsColors.surface,
          borderRadius: BorderRadius.circular(EmsRadius.sm),
          boxShadow: EmsShadows.card,
        ),
      ),
      expansionTileTheme: ExpansionTileThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EmsRadius.sm)),
        collapsedShape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(EmsRadius.sm)),
        expansionAnimationStyle: AnimationStyle(
            curve: const Cubic(0.16, 1, 0.3, 1),
            duration: const Duration(milliseconds: 420)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: EmsColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EmsRadius.xl)),
        titleTextStyle: text.displaySmall,
        contentTextStyle: text.bodyMedium,
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: EmsColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shadowColor: const Color(0x330F1A2A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EmsRadius.md),
          side: const BorderSide(color: EmsColors.line),
        ),
        textStyle: text.bodyMedium,
      ),
      menuTheme: MenuThemeData(
        style: MenuStyle(
          backgroundColor: const WidgetStatePropertyAll(EmsColors.surface),
          surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(EmsRadius.md))),
        ),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: EmsColors.ink,
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: text.bodySmall?.copyWith(color: Colors.white),
        waitDuration: const Duration(milliseconds: 400),
      ),
      scrollbarTheme: ScrollbarThemeData(
        radius: const Radius.circular(8),
        thickness: const WidgetStatePropertyAll(6),
        thumbColor: WidgetStatePropertyAll(EmsColors.ink.withValues(alpha: 0.18)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: EmsColors.brand,
        linearTrackColor: EmsColors.line,
        circularTrackColor: Colors.transparent,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: EmsColors.ink,
        behavior: SnackBarBehavior.floating,
        contentTextStyle: text.bodyMedium?.copyWith(color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EmsRadius.md)),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: EmsColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EmsRadius.xl)),
        headerBackgroundColor: EmsColors.night,
        headerForegroundColor: Colors.white,
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: EmsColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EmsRadius.xl)),
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: EmsColors.night,
        surfaceTintColor: Colors.transparent,
        width: 288,
      ),
      cupertinoOverrideTheme: const CupertinoThemeData(primaryColor: EmsColors.brandDeep),
    );
  }
}
