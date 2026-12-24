import 'package:flutter_test/flutter_test.dart';
import 'package:kosfinder/core/supabase_config.dart';

void main() {
  test('SupabaseConfig handles uninitialized dotenv safely', () {
    expect(SupabaseConfig.url, isA<String>());
    expect(SupabaseConfig.publishableKey, isA<String>());
    expect(SupabaseConfig.isConfigured, isA<bool>());
  });
}
