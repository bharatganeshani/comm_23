import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'core/constants/supabase_config.dart';
import 'core/services/maps_api_loader_stub.dart'
    if (dart.library.html) 'core/services/maps_api_loader_web.dart'
    as maps_api;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  try {
    await maps_api.loadGoogleMapsApi(dotenv.env[AIzaSyCpJLKPS7IRkKCo45AwyfZ5ABPjDhilE3Q]);
  } catch (error) {
    debugPrint('Google Maps JavaScript API failed to load: $error');
  }
  await Supabase.initialize(
    url: SupabaseConfig.url,
    publishableKey: SupabaseConfig.anonKey,
  );
  runApp(const App());
}
