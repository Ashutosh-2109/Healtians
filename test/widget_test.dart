import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:healthians/core/constants/api_constants.dart';
import 'package:healthians/main.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    
    // Mock SharedPreferences to avoid MissingPluginException in tests
    SharedPreferences.setMockInitialValues({});
    
    try {
      await Supabase.initialize(
        url: ApiConstants.supabaseUrl,
        publishableKey: ApiConstants.supabaseAnonKey,
      );
    } catch (_) {
      // Already initialized
    }
    
    try {
      await GoogleSignIn.instance.initialize();
    } catch (_) {
      // Already initialized
    }
  });

  testWidgets('App smoke test - Redirects to login', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: HealthiansApp()));
    await tester.pumpAndSettle(); // Wait for route transitions

    // Verify that the login screen shows up (contains brand title and google button)
    expect(find.text('Healthians'), findsWidgets);
    expect(find.text('Continue with Google'), findsOneWidget);
  });
}
