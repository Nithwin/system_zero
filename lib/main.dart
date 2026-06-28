import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'presentation/onboarding/onboarding_screen.dart';
import 'presentation/hud/hud_screen.dart';
import 'presentation/time_shadow/time_shadow_screen.dart';
import 'presentation/sos_raid/sos_raid_screen.dart';
import 'presentation/rules/rules_screen.dart';
import 'providers.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: AppTheme.backgroundDark,
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  runApp(const ProviderScope(child: SystemZeroApp()));
}

class SystemZeroApp extends StatelessWidget {
  const SystemZeroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'System Zero',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const AppShell(),
    );
  }
}

/// App shell that checks DB for onboarding completion
class AppShell extends ConsumerWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onboardingAsync = ref.watch(isOnboardingCompletedProvider);

    return onboardingAsync.when(
      loading: () => const Scaffold(
        backgroundColor: AppTheme.backgroundDark,
        body: Center(child: CircularProgressIndicator(color: AppTheme.neonCyan)),
      ),
      error: (_, __) => const Scaffold(
        backgroundColor: AppTheme.backgroundDark,
        body: Center(child: Text('System Error', style: TextStyle(color: AppTheme.systemRed))),
      ),
      data: (isCompleted) {
        if (!isCompleted) {
          return OnboardingScreen(
            onComplete: () {
              // Invalidate provider to re-check DB
              ref.invalidate(isOnboardingCompletedProvider);
            },
          );
        }
        return const MainNavigation();
      },
    );
  }
}

/// Bottom navigation shell for the four main HUD sections.
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      HudScreen(onNavigateTab: (i) => setState(() => _currentIndex = i)),
      const TimeShadowScreen(),
      const SosRaidScreen(),
      const RulesScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.surfaceCard,
          border: Border(
            top: BorderSide(color: AppTheme.neonCyan.withOpacity(0.15), width: 1),
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.neonCyan.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: AppTheme.neonCyan,
          unselectedItemColor: AppTheme.textMuted.withOpacity(0.5),
          selectedFontSize: 11,
          unselectedFontSize: 10,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: 'HUD'),
            BottomNavigationBarItem(icon: Icon(Icons.bar_chart_rounded), label: 'Time Shadow'),
            BottomNavigationBarItem(icon: Icon(Icons.warning_amber_rounded), label: 'SOS'),
            BottomNavigationBarItem(icon: Icon(Icons.auto_awesome), label: 'AI Rules'),
          ],
        ),
      ),
    );
  }
}
