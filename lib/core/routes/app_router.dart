import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/core/routes/app_routes.dart';
import 'package:flutter_projects/features/auth/presentation/ui/login_screen.dart';
import 'package:flutter_projects/features/auth/presentation/ui/register_screen.dart';
import 'package:flutter_projects/features/jobs/presentation/ui/job_details_screen.dart';
import 'package:flutter_projects/features/jobs/presentation/ui/job_screen.dart';
import 'package:flutter_projects/features/profile/presentation/ui/profile_setup_screen.dart';

import '../../features/jobs/data/models/job_model.dart';

class AppRouter {
  static Route<dynamic>? onGenerateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.loginScreen:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );
      case AppRoutes.registerScreen:
        return MaterialPageRoute(
          builder: (_) => const RegisterScreen(),
          settings: settings,
        );
      case AppRoutes.profileSetupScreen:
        final uid = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => ProfileSetupScreen(uid: uid),
          settings: settings,
        );
      case AppRoutes.homeScreen:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Home Screen'),
            ),
          ),
          settings: settings,
        );
      case AppRoutes.jobScreen:
        return MaterialPageRoute(
            builder: (_)=>JobsScreen(),
          settings: settings,
        );
      case AppRoutes.jobDetailsScreen:
        final args = settings.arguments;
        if(args is! Job){
          return MaterialPageRoute(
              builder: (_)=>const Scaffold(
                body: Center(
                   child: Text('Invalid job data'),
                ),
              ),
          );
        }
        return MaterialPageRoute(
            builder: (_)=>JobDetailsScreen(job: args),
            settings: settings ,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
          settings: settings,
        );
    }
  }
}
