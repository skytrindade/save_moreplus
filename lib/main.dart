import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:save_more/app/app_bindings.dart';
import 'package:save_more/app/routes/app_routes.dart';
import 'package:save_more/app/routes/route_names.dart';
import 'package:save_more/app/theme/app_theme.dart';
import 'package:save_more/core/constants/supabase_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();

  await Supabase.initialize(
    url: SupabaseConfig.url,
    anonKey: SupabaseConfig.anonKey,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Save More',
      theme: AppTheme.lightTheme,
      initialRoute: RouteNames.splash,
      getPages: AppRoutes.routes,
      initialBinding: AppBinding(),
    );
  }
}
