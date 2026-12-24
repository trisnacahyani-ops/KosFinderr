import 'package:flutter_dotenv/flutter_dotenv.dart';

class SupabaseConfig {
  static String get url {
    if (dotenv.isInitialized) {
      final envUrl = dotenv.env['SUPABASE_URL'] ?? '';
      if (envUrl.isNotEmpty) return envUrl;
    }
    return const String.fromEnvironment('SUPABASE_URL');
  }

  static String get publishableKey {
    if (dotenv.isInitialized) {
      final envKey = dotenv.env['SUPABASE_PUBLISHABLE_KEY'] ?? '';
      if (envKey.isNotEmpty) return envKey;
    }
    return const String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');
  }

  static bool get isConfigured => url.isNotEmpty && publishableKey.isNotEmpty;
}
