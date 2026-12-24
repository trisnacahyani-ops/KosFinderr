import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kosfinder/core/supabase_config.dart';

void main() {
  test('SupabaseConfig handles uninitialized dotenv safely', () {
    expect(dotenv.isInitialized, isFalse);
    expect(SupabaseConfig.url, isA<String>());
    expect(SupabaseConfig.publishableKey, isA<String>());
    expect(SupabaseConfig.isConfigured, isFalse);
  });

  test('SupabaseConfig reads values when dotenv is initialized', () {
    dotenv.testLoad(
      fileInput: '''
SUPABASE_URL=https://example.supabase.co
SUPABASE_PUBLISHABLE_KEY=test-publishable-key
''',
    );

    expect(dotenv.isInitialized, isTrue);
    expect(SupabaseConfig.url, 'https://example.supabase.co');
    expect(SupabaseConfig.publishableKey, 'test-publishable-key');
    expect(SupabaseConfig.isConfigured, isTrue);
  });
}
