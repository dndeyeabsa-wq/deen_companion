import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/quran/quran_screen.dart';
import '../../presentation/screens/quran/quran_detail_screen.dart';
import '../../presentation/screens/hadith/hadith_screen.dart';
import '../../presentation/screens/salawat/salawat_screen.dart';
import '../../presentation/screens/prayer/prayer_screen.dart';
import '../../presentation/screens/dhikr/dhikr_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';
import '../../presentation/screens/auth/login_screen.dart';        // <-- AJOUT
import '../../presentation/screens/auth/register_screen.dart';     // <-- AJOUT
import '../../presentation/screens/calendar/islamic_calendar_screen.dart';
import '../../presentation/screens/tassawouf/tassawouf_screen.dart';
import '../widgets/main_scaffold.dart';
import '../../services/auth/auth_service.dart'; // <-- AJOUT
import '../../presentation/screens/zakat/zakat_calculator_screen.dart';
import '../../presentation/screens/prophet/prophet_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) async {
      // Vérifier si l'utilisateur est connecté
      final isLoggedIn = await AuthService().isLoggedIn;
      final isAuthRoute = state.matchedLocation == '/login' || 
                          state.matchedLocation == '/register' ||
                          state.matchedLocation == '/forgot-password';

      // Si non connecté et pas sur une page d'auth, rediriger vers login
      if (!isLoggedIn && !isAuthRoute) {
        return '/login';
      }

      // Si connecté et sur une page d'auth, rediriger vers l'accueil
      if (isLoggedIn && isAuthRoute) {
        return '/';
      }

      return null;
    },
    routes: [
      // Routes d'authentification (sans ShellRoute)
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      

      // Routes principales (avec ShellRoute)
      ShellRoute(
        builder: (context, state, child) => MainScaffold(child: child),
        routes: [
          GoRoute(
            path: '/',
            name: 'home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/quran',
            name: 'quran',
            builder: (context, state) => const QuranScreen(),
            routes: [
              GoRoute(
                path: 'surah/:id',
                name: 'surah',
                builder: (context, state) {
                  final id = int.parse(state.pathParameters['id'] ?? '1');
                  return QuranDetailScreen(surahId: id);
                },
                
              ),
            ],
          ),
          GoRoute(
            path: '/hadith',
            name: 'hadith',
            builder: (context, state) => const HadithScreen(),
          ),
          GoRoute(
            path: '/salawat',
            name: 'salawat',
            builder: (context, state) => const SalawatScreen(),
          ),
          GoRoute(
            path: '/prayer',
            name: 'prayer',
            builder: (context, state) => const PrayerScreen(),
          ),
          GoRoute(
            path: '/dhikr',
            name: 'dhikr',
            builder: (context, state) => const DhikrScreen(),
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),
          GoRoute(
  path: '/calendar',
  name: 'calendar',
  builder: (context, state) => const IslamicCalendarScreen(),
),
GoRoute(
  path: '/tassawouf',
  name: 'tassawouf',
  builder: (context, state) => const TassawoufScreen(),
),
GoRoute(
  path: '/zakat',
  name: 'zakat',
  builder: (context, state) => const ZakatCalculatorScreen(),
),
GoRoute(
  path: '/prophet',
  name: 'prophet',
  builder: (context, state) => const ProphetScreen(),
),

        ],
      ),
    ],
  );
});