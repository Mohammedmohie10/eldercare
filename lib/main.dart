import 'package:device_preview/device_preview.dart';
import 'package:eldersafe_app/core/config/app_config.dart';
import 'package:eldersafe_app/core/features/alert/screens/acked_screen.dart';
import 'package:eldersafe_app/core/features/alert/screens/alert_screen.dart';
import 'package:eldersafe_app/core/features/auth/screens/login_screen.dart';
import 'package:eldersafe_app/core/features/auth/screens/register_screen.dart';
import 'package:eldersafe_app/core/features/events/screens/events_details_screen.dart';
import 'package:eldersafe_app/core/features/home/home_screen.dart';
import 'package:eldersafe_app/core/features/rooms/screens/add_room_screen.dart';
import 'package:eldersafe_app/core/features/rooms/screens/rooms_details_screen.dart';
import 'package:eldersafe_app/core/providers/fall_provider.dart';
import 'package:eldersafe_app/core/providers/monitor_provider.dart';
import 'package:eldersafe_app/core/services/alarm_player.dart';
import 'package:eldersafe_app/core/services/api_client.dart';
import 'package:eldersafe_app/core/services/realtime_service.dart';
import 'package:eldersafe_app/core/utils/app_routes.dart';
import 'package:eldersafe_app/core/utils/app_theme.dart';
import 'package:eldersafe_app/core/widgets/alert_overlay.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
           providers: [
        Provider<ApiClient>(create: (_) => ApiClient()),
                Provider<AlarmPlayer>(
          create: (_) => AlarmPlayer(),
          dispose: (_, player) => player.dispose(),
        ),
        // اتصال Socket.IO الوحيد في التطبيق. بيتفتح مرة واحدة هنا.
        Provider<RealtimeService>(
          create: (_) =>
              RealtimeService()..connect(serverUrl: AppConfig.baseUrl),
          dispose: (_, service) => service.dispose(),
        ),
        // طبقة البيانات الجديدة (API + Socket). lazy: false عشان تبدأ تحمّل فورًا.
        ChangeNotifierProvider<MonitorProvider>(
          lazy: false,
          create: (context) => MonitorProvider(
            context.read<RealtimeService>(),
            context.read<ApiClient>(),
          )..initialize(),
        ),
        // القديم: لسه مستخدم في شاشة الإنذار والإعدادات. هنشيله في التنضيف.
        ChangeNotifierProvider<FallProvider>(
          lazy: false,
          create: (context) => FallProvider(context.read<RealtimeService>()),
        ),
      ],
      child: DevicePreview(
        enabled: !kReleaseMode,
        builder: (context) => const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "ElderCare",
      debugShowCheckedModeBanner: false,
      navigatorKey: AppRoutes.navigatorKey,
      theme: AppTheme.lightTheme,
                builder: (context, child) =>
          AlertOverlay(child: child ?? const SizedBox.shrink()),
      routes: {
        AppRoutes.loginRoutename: (context) => const LoginScreen(),
        AppRoutes.registerRoutename: (context) => const RegisterScreen(),
        AppRoutes.homeRoutename: (context) => const HomeScreen(),
        AppRoutes.alertRoutename: (context) => const AlertScreen(),
        AppRoutes.ackedRoutename: (context) => const AckedScreen(),
        AppRoutes.roomDetailsRoutename: (context) =>
            const RoomDetailsScreen(),
        AppRoutes.addRoomRoutename: (context) => const AddRoomScreen(),
        AppRoutes.eventDetailsRoutename: (context) =>
            const EventDetailsScreen(),
      },
      initialRoute: AppRoutes.loginRoutename,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}