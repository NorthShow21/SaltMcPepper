import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:saltmcpepper/src/recipes/presentation/screens/team_profile_screen.dart';
import 'package:device_preview/device_preview.dart';
import 'package:saltmcpepper/src/core/animation/page_transition.dart';
import 'package:saltmcpepper/src/core/theme/app_theme.dart';
import 'package:saltmcpepper/src/onboarding/onboarding_screen.dart';
import 'package:saltmcpepper/src/recipes/domain/recipe.dart';
import 'package:saltmcpepper/src/recipes/presentation/screens/home_screen.dart';
import 'package:saltmcpepper/src/recipes/presentation/screens/recipe_details_screen.dart';
import 'package:saltmcpepper/src/recipes/presentation/screens/login_screen.dart';
import 'package:saltmcpepper/src/recipes/presentation/screens/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDWG_hRfXPG13UVTBxkoY58fC7D91kz8NA",
            appId: "1:640166053803:web:923311c58e4f66a556f4ee",
            messagingSenderId: "640166053803",
            projectId: "saltmcpepper-3db76"));
  }
  await Firebase.initializeApp();
  runApp(const ProviderScope(child: DribbleChallenge()));
  // runApp(DevicePreview(
  //     enabled: true,
  //     builder: (context) {
  //       return const ProviderScope(child: DribbleChallenge());
  //     }));
}

class DribbleChallenge extends StatelessWidget {
  const DribbleChallenge({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: DevicePreview.locale(context),
      home: const OnBoardingScreen(),
      debugShowCheckedModeBanner: false,
      onGenerateRoute: (settings) {
        return switch (settings.name) {
          'home' => NoAnimationTransition(
              builder: (context) => const HomeScreen(),
            ),
          'recipe_details' => NoAnimationTransition(
              builder: (context) =>
                  RecipeDetailsScreen(recipe: settings.arguments as Recipe),
            ),
          'login' => NoAnimationTransition(
              builder: (context) => const LoginScreen(),
            ),
          'register' => NoAnimationTransition(
              builder: (context) => const RegisterScreen(),
            ),
          'team_profile' => NoAnimationTransition(
              builder: (context) => const TeamProfileScreen(),
            ),
          _ => NoAnimationTransition(builder: (context) => const HomeScreen())
        };
      },
      theme: mainTheme,
      darkTheme: mainTheme,
      themeMode: ThemeMode.dark,
    );
  }
}
