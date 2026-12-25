import 'package:material_ui/material_ui.dart';

/// Global navigator access so the side menu can live outside the Navigator
/// (it stays still while only the page content transitions).
class EmsNav {
  EmsNav._();

  static final GlobalKey<NavigatorState> key = GlobalKey<NavigatorState>();
  static final ValueNotifier<String?> current = ValueNotifier<String?>(null);
  static final NavigatorObserver observer = _EmsRouteObserver();

  static NavigatorState? get navigator => key.currentState;
}

class _EmsRouteObserver extends NavigatorObserver {
  void _set(Route<dynamic>? route) {
    final name = route?.settings.name;
    if (route is PageRoute && name != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        EmsNav.current.value = name;
      });
    }
  }

  @override
  void didPush(Route route, Route? previousRoute) => _set(route);
  @override
  void didReplace({Route? newRoute, Route? oldRoute}) => _set(newRoute);
  @override
  void didPop(Route route, Route? previousRoute) {
    if (route is PageRoute) _set(previousRoute);
  }

  @override
  void didRemove(Route route, Route? previousRoute) {
    if (route is PageRoute && previousRoute != null) _set(previousRoute);
  }
}
