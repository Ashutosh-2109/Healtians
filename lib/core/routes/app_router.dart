import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/auth/screens/auth_screen.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/doctor/screens/doctor_home_screen.dart';
import 'package:flutter/widgets.dart';
import '../../features/admin/screens/admin_home_screen.dart';
import '../../features/consultation/screens/consultation_screen.dart';
import '../../features/hospitals/screens/hospitals_screen.dart';
import '../../features/ambulance/screens/ambulance_screen.dart';
import '../../features/consultation/screens/doctor_search_screen.dart';
import '../../features/consultation/screens/blood_test_screen.dart';
import '../../features/consultation/screens/diagnostic_search_screen.dart';
import '../../features/auth/screens/profile_completion_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
      (dynamic _) => notifyListeners(),
    );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    refreshListenable: GoRouterRefreshStream(Supabase.instance.client.auth.onAuthStateChange),
    redirect: (context, state) {
      final user = Supabase.instance.client.auth.currentUser;
      final isLoggedIn = user != null;
      final isGoingToAuth = state.matchedLocation == '/auth';

      if (!isLoggedIn && !isGoingToAuth) {
        return '/auth';
      }

      if (isLoggedIn) {
        final profileCompleted = user.userMetadata?['profile_completed'] == true;
        final isGoingToProfileCompletion = state.matchedLocation == '/profile-completion';

        if (!profileCompleted && !isGoingToProfileCompletion) {
          return '/profile-completion';
        }

        if (profileCompleted && isGoingToProfileCompletion) {
          return '/';
        }

        final role = user.userMetadata?['role'] as String? ?? 'user';
        final isGoingToDoctor = state.matchedLocation == '/doctor' || state.matchedLocation.startsWith('/doctor/');
        final isGoingToAdmin = state.matchedLocation.startsWith('/admin');

        if (isGoingToAuth) {
          if (role == 'doctor') return '/doctor';
          if (role == 'admin') return '/admin';
          return '/';
        }

        // Prevent users from accessing other portals
        if (role == 'user' && (isGoingToDoctor || isGoingToAdmin)) return '/';
        if (role == 'doctor' && isGoingToAdmin) return '/doctor';
        if (role == 'admin' && isGoingToDoctor) return '/admin';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/auth',
        builder: (context, state) => const AuthScreen(),
      ),
      GoRoute(
        path: '/profile-completion',
        builder: (context, state) => const ProfileCompletionScreen(),
      ),
      GoRoute(
        path: '/doctor',
        builder: (context, state) => const DoctorHomeScreen(),
      ),
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminHomeScreen(),
      ),
      GoRoute(
        path: '/consultation',
        builder: (context, state) => const ConsultationScreen(),
      ),
      GoRoute(
        path: '/hospitals',
        builder: (context, state) => const HospitalsScreen(),
      ),
      GoRoute(
        path: '/ambulance',
        builder: (context, state) => const AmbulanceScreen(),
      ),
      GoRoute(
        path: '/doctors',
        builder: (context, state) => const DoctorSearchScreen(),
      ),
      GoRoute(
        path: '/blood-tests',
        builder: (context, state) => const BloodTestScreen(),
      ),
      GoRoute(
        path: '/diagnostics',
        builder: (context, state) => const DiagnosticSearchScreen(),
      ),
    ],
  );
});
