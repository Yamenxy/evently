import 'package:flutter/material.dart';

import '../screens/auth/forgot_password_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/events/add_event_screen.dart';
import '../screens/events/edit_event_screen.dart';
import '../screens/events/event_details_screen.dart';
import '../screens/events/calendar_screen.dart';
import '../screens/home/home_shell.dart';
import '../screens/home/settings_screen.dart';
import '../screens/onboarding/onboarding_flow_screen.dart';
import '../screens/onboarding/onboarding_start_screen.dart';
import '../screens/splash_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboardingStart = '/onboarding-start';
  static const String onboardingFlow = '/onboarding-flow';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';
  static const String addEvent = '/add-event';
  static const String editEvent = '/edit-event';
  static const String eventDetails = '/event-details';
  static const String calendar = '/calendar';
  static const String settings = '/settings';

  static Map<String, WidgetBuilder> get routes => {
    splash: (context) => const SplashScreen(),
    onboardingStart: (context) => const OnboardingStartScreen(),
    onboardingFlow: (context) => const OnboardingFlowScreen(),
    login: (context) => const LoginScreen(),
    register: (context) => const RegisterScreen(),
    forgotPassword: (context) => const ForgotPasswordScreen(),
    home: (context) => const HomeShell(),
    addEvent: (context) => const AddEventScreen(),
    editEvent: (context) => const EditEventScreen(),
    eventDetails: (context) => const EventDetailsScreen(),
    calendar: (context) => const CalendarScreen(),
    settings: (context) => const SettingsScreen(),
  };
}
