import 'package:ems/features/about/views/about_page.dart';
import 'package:ems/features/account/views/sign_in_page.dart';
import 'package:ems/features/adminstration/views/permissions_screen.dart';
import 'package:ems/features/adminstration/views/profile_screen.dart';
import 'package:ems/features/adminstration/views/user_view/users_screen.dart';
import 'package:ems/features/analysis/views/analysis_screen.dart';
import 'package:ems/features/consumption/views/consumption_screen.dart';
import 'package:ems/features/dashboard/views/dashboard_page.dart';
import 'package:ems/features/meter/views/interface_view/interface_screen.dart';
import 'package:ems/features/meter/views/meter_view/meter.dart';
import 'package:ems/features/meter/views/meter_type_view/meter_type.dart';
import 'package:ems/features/meter/views/readings_page.dart/readings.dart';
import 'package:ems/features/notifications/views/notifications.dart';
import 'package:ems/features/parameter/views/parameter_view/parameter.dart';
import 'package:ems/features/parameter/views/parameter_group_view/parameter_group.dart';
import 'package:ems/features/parameter/views/parameter_unit_view/parameter_unit.dart';
import 'package:ems/features/reporting/views/history_view.dart';
import 'package:ems/features/settings/views/Settings_page.dart';
import 'package:ems/features/tag/views/tag_screen.dart';
import 'package:ems/features/theme/views/theme_page.dart';
import 'package:ems/features/zoning/views/apartment_views/apartment_screen.dart';
import 'package:ems/features/zoning/views/building_views/building_screen.dart';
import 'package:ems/features/zoning/views/common_location_views/common_location_screen.dart';
import 'package:ems/features/zoning/views/db_views/db_screen.dart';
import 'package:ems/features/zoning/views/floor_views/floor_screen.dart';
import 'package:ems/features/zoning/views/mdb_views/mdb_screen.dart';
import 'package:ems/features/zoning/views/section_views/section.dart';
import 'package:ems/features/zoning/views/smdb_views/smdb_screen.dart';
import 'package:ems/features/zoning_diagram.dart/views/zoning_diagram.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ems/core/design/ems_page_route.dart';
import 'package:ems/core/routes/routes.dart';
import 'package:ems/features/splash_screen/views/splash_screen_page.dart';
import '../../features/reporting/views/current_download_report_page.dart';
import '../../features/reporting/views/current_pdf_view/current_pdf_page.dart';
import '../../features/reporting/views/current_report_page.dart';
import '../../features/reporting/views/reporting_settings_page.dart';
import '../../features/zoning/views/city_views/city_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoutes(RouteSettings settings) {
    print('Current Route: ' + settings.name!);
    final Map arguments = (settings.arguments ?? {}) as Map;

    switch (settings.name) {
      case AppRoutes.SPLASH_SCREEN_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const SplashScreen());
        }

      case AppRoutes.ZONING_DIAGRAM_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const ZoningDiagramScreen());
        }

      case AppRoutes.ZONING_CITY_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const CityScreen());
        }

      case AppRoutes.ZONING_BUILDING_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const BuildingScreen());
        }

      case AppRoutes.ZONING_APARTMENT_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const ApartmentScreen());
        }
      case AppRoutes.ZONING_COMMON_LOCATION_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,
              builder: (_) => const CommonLocationScreen());
        }
      case AppRoutes.ZONING_FLOOR_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const FloorScreen());
        }
      case AppRoutes.ZONING_SECTION_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const SectionScreen());
        }
      case AppRoutes.ZONING_MDB_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const MDBScreen());
        }
      case AppRoutes.ZONING_SMDB_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const SMDBScreen());
        }
      case AppRoutes.ZONING_DB_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const DBScreen());
        }
      case AppRoutes.INTERFACE_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const InterfaceScreen());
        }
      case AppRoutes.METER_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const MeterScreen());
        }
      case AppRoutes.METER_TYPE_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const MeterTypeScreen());
        }
      case AppRoutes.TAG_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const TagScreen());
        }
      case AppRoutes.PARAMETER_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const ParameterPage());
        }
      case AppRoutes.PARAMETER_GROUP_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const ParameterGroupPage());
        }
      case AppRoutes.PARAMETER_UNIT_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const ParameterUnitScreen());
        }

      case AppRoutes.SIGN_IN_PAGE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const SignInPage());
        }

      case AppRoutes.DASHBOARD_PAGE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const DashboardPage());
        }
      case AppRoutes.PROFILE_PAGE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const ProfileScreen());
        }
      case AppRoutes.USERS_PAGE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const UserScreen());
        }
      case AppRoutes.PERMISSIONS_PAGE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const PermissionsScreen());
        }

      case AppRoutes.CONSUMPTIONS_PAGE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const ConsumptionPage());
        }
      case AppRoutes.Reporting_SETTINGS_PAGE:
        {
          return EmsPageRoute(
              settings: settings,
              builder: (_) => const ReportingSettingsPage());
        }
      case AppRoutes.Current_Report_PAGE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const CurrentReportPage());
        }
      case AppRoutes.Notifications_PAGE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const NotificationsScreen());
        }

      case AppRoutes.ANALYSIS_PAGE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const AnalysisPage());
        }
      case AppRoutes.THEME_PAGE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => ThemePage());
        }
      case AppRoutes.SETTINGS_PAGE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const SettingScreen());
        }
      case AppRoutes.ABOUT_PAGE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const AboutPage());
        }
      case AppRoutes.Reporting_HISTORY_PAGE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const HistoryScreen());
        }
      case AppRoutes.REAGINGS_ROUTE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const ReadingsScreen());
        }
      case AppRoutes.Current_PDF_PAGE:
        {
          return EmsPageRoute(
              settings: settings,builder: (_) => const CurrentPDFScreen());
        }

      case AppRoutes.Current_DOWNLOAD_PDF_PAGE:
        {
          return EmsPageRoute(
              settings: settings,
              builder: (_) => CurrentDownloadReportPage(
                    documentBytes: arguments['documentBytes'],
                  ));
        }
      default:
        return EmsPageRoute(
              settings: settings,
            builder: (_) => Scaffold(
                  body: Center(
                      child: Text('No route defined for ${settings.name}.')),
                ));
    }
  }
}
