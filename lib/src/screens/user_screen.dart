import 'package:flutter/material.dart';
import '../database/storage_manager.dart';
import '../models/user_preferences.dart';
import '../utils/visual_theme.dart';
import 'dashboard_view.dart';
import 'welcome_view.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  final _storage = StorageManager.instance;
  bool _isInitialized = false;
  UserPreferences? _preferences;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      debugPrint('Spore Print opening the glade…');
      await _storage.database;
      final prefs = await _storage.getPreferences();
      setState(() {
        _preferences = prefs;
        _isInitialized = true;
      });
    } catch (e, stackTrace) {
      debugPrint('Error initializing app: $e');
      debugPrint('Stack trace: $stackTrace');
      setState(() {
        _preferences = UserPreferences();
        _isInitialized = true;
      });
    }
  }

  Future<void> _reloadPreferences() async {
    try {
      final prefs = await _storage.getPreferences();
      setState(() => _preferences = prefs);
    } catch (e) {
      debugPrint('Error reloading preferences: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    ThemeMode themeMode = ThemeMode.system;
    if (_preferences != null) {
      switch (_preferences!.theme) {
        case 'light':
          themeMode = ThemeMode.light;
          break;
        case 'dark':
          themeMode = ThemeMode.dark;
          break;
        default:
          themeMode = ThemeMode.system;
      }
    }

    return MaterialApp(
      title: 'Spore Print',
      debugShowCheckedModeBanner: false,
      theme: VisualTheme.lightTheme,
      darkTheme: VisualTheme.darkTheme,
      themeMode: themeMode,
      home: Builder(
        builder: (context) {
          if (!_isInitialized || _preferences == null) {
            return const _BootScreen();
          }
          return _preferences!.showOnboarding
              ? const WelcomeView()
              : DashboardView(onSettingsChanged: _reloadPreferences);
        },
      ),
      routes: {
        '/dashboard': (context) => DashboardView(onSettingsChanged: _reloadPreferences),
      },
    );
  }
}

class _BootScreen extends StatelessWidget {
  const _BootScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VisualTheme.nova,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(44),
              ),
              child: const Icon(Icons.park_rounded, size: 44, color: Colors.white),
            ),
            const SizedBox(height: 22),
            Text('Spore Print', style: VisualTheme.display(34, color: Colors.white)),
            const SizedBox(height: 6),
            Text(
              'Lifting the leaf litter…',
              style: VisualTheme.body(15, color: Colors.white.withValues(alpha: 0.8)),
            ),
          ],
        ),
      ),
    );
  }
}
