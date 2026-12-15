import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/domain/models/user_role.dart';
import '../features/auth/presentation/screens/welcome_screen.dart';
import '../features/auth/presentation/screens/role_selection_screen.dart';
import '../features/auth/presentation/screens/register_screen.dart';

class AppRoutes {
  AppRoutes._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const WelcomeScreen()),

      GoRoute(
        path: '/select-role',
        builder: (context, state) => const RoleSelectionScreen(),
      ),

      GoRoute(
        path: '/register/:role',
        builder: (context, state) {
          final roleParam = state.pathParameters['role'];

          if (roleParam != 'client' && roleParam != 'caregiver') {
            return Scaffold(
              appBar: AppBar(title: const Text('Error')),
              body: Center(
                child: TextButton(
                  onPressed: () {
                    context.go('/select-role');
                  },
                  child: const Text('Perfil no válido. Volver'),
                ),
              ),
            );
          }

          final role = roleParam == 'client'
              ? UserRole.client
              : UserRole.caregiver;

          return RegisterScreen(role: role);
        },
      ),

      GoRoute(
        path: '/login',
        builder: (context, state) => Scaffold(
          appBar: AppBar(title: const Text('Iniciar sesión')),
          body: const Center(child: Text('Inicio de sesión')),
        ),
      ),
    ],
  );
}
