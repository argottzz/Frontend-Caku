import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/theme/app_theme.dart';
import 'screens/auth/login_screen.dart';
import 'screens/admin/admin_shell.dart';
import 'screens/customer/customer_shell.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/splash_screen.dart';
import 'state/app_scope.dart';
import 'state/auth_controller.dart';

class CakuApp extends StatefulWidget {
  const CakuApp({super.key, required this.services});

  final AppServices services;

  @override
  State<CakuApp> createState() => _CakuAppState();
}

class _CakuAppState extends State<CakuApp> {
  late Future<void> _bootstrap;

  @override
  void initState() {
    super.initState();
    _bootstrap = _prepare();
  }

  Future<void> _prepare() async {
    await Future.wait([
      widget.services.auth.initialize(),
      widget.services.cart.restore(),
      Future<void>.delayed(const Duration(milliseconds: 700)),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      services: widget.services,
      child: AuthScope(
        controller: widget.services.auth,
        child: CartScope(
          controller: widget.services.cart,
          child: MaterialApp(
            title: 'CAKU',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            locale: const Locale('id'),
            supportedLocales: const [Locale('id'), Locale('en')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: FutureBuilder<void>(
              future: _bootstrap,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const SplashScreen();
                }
                return const RootGate();
              },
            ),
          ),
        ),
      ),
    );
  }
}

class RootGate extends StatefulWidget {
  const RootGate({super.key});

  @override
  State<RootGate> createState() => _RootGateState();
}

class _RootGateState extends State<RootGate> {
  AuthStatus? _lastStatus;
  Future<bool>? _onboardingFuture;
  AuthController? _auth;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final auth = AuthScope.of(context);
    if (_auth != auth) {
      _auth?.removeListener(_onAuthChanged);
      _auth = auth;
      _auth?.addListener(_onAuthChanged);
    }
    if (_lastStatus != auth.status) {
      final previous = _lastStatus;
      _lastStatus = auth.status;
      if (previous == AuthStatus.authenticated &&
          auth.status == AuthStatus.unauthenticated) {
        _onboardingFuture = null;
      }
      if (previous != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          final navigator = Navigator.maybeOf(context);
          if (navigator != null && navigator.canPop()) {
            navigator.popUntil((route) => route.isFirst);
          }
        });
      }
    }
    _onboardingFuture ??= AppScope.read(context).storage.readOnboardingSeen();
  }

  void _onAuthChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _auth?.removeListener(_onAuthChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final future = _onboardingFuture;
    if (future == null) {
      return const SplashScreen();
    }
    return FutureBuilder<bool>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const SplashScreen();
        }
        if (snapshot.data != true) {
          return const OnboardingScreen();
        }
        final auth = AuthScope.of(context);
        return switch (auth.status) {
          AuthStatus.initializing => const SplashScreen(),
          AuthStatus.unauthenticated => const LoginScreen(),
          AuthStatus.authenticated =>
            auth.isAdmin ? const AdminShell() : const CustomerShell(),
        };
      },
    );
  }
}
