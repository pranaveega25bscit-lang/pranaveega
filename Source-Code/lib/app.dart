import 'package:material_ui/material_ui.dart';

import 'theme/app_theme.dart';

class BuywiseApp extends StatefulWidget {
  const BuywiseApp({super.key});

  @override
  State<BuywiseApp> createState() => _BuywiseAppState();
}

class _BuywiseAppState extends State<BuywiseApp> {
  ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;

  void _cycleThemeMode() {
    setState(() {
      _themeMode = switch (_themeMode) {
        ThemeMode.system => ThemeMode.light,
        ThemeMode.light => ThemeMode.dark,
        ThemeMode.dark => ThemeMode.system,
      };
    });
  }

  IconData get _themeIcon => switch (_themeMode) {
        ThemeMode.system => Icons.brightness_auto_outlined,
        ThemeMode.light => Icons.light_mode_outlined,
        ThemeMode.dark => Icons.dark_mode_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final destinations = <NavigationDestination>[
      const NavigationDestination(
        icon: Icon(Icons.home_outlined),
        selectedIcon: Icon(Icons.home_rounded),
        label: 'Home',
      ),
      const NavigationDestination(
        icon: Icon(Icons.gavel_outlined),
        selectedIcon: Icon(Icons.gavel_rounded),
        label: 'Rights',
      ),
      const NavigationDestination(
        icon: Icon(Icons.verified_user_outlined),
        selectedIcon: Icon(Icons.verified_user_rounded),
        label: 'Safety',
      ),
      const NavigationDestination(
        icon: Icon(Icons.receipt_long_outlined),
        selectedIcon: Icon(Icons.receipt_long_rounded),
        label: 'Records',
      ),
      const NavigationDestination(
        icon: Icon(Icons.school_outlined),
        selectedIcon: Icon(Icons.school_rounded),
        label: 'Learn',
      ),
    ];

    final pages = <Widget>[
      _ShellPlaceholder(
        title: 'Buywise Home',
        subtitle: 'Online shopping legal awareness & consumer protection',
        onNavigate: (i) => setState(() => _selectedIndex = i),
      ),
      const _ShellPlaceholder(
        title: 'Consumer Rights',
        subtitle: 'Shopper rights, refunds, defects & terms',
      ),
      const _ShellPlaceholder(
        title: 'Shopping Safety',
        subtitle: 'Scam awareness, checklist & payment security',
      ),
      const _ShellPlaceholder(
        title: 'Purchase Records',
        subtitle: 'Transactions, evidence & issue tracker',
      ),
      const _ShellPlaceholder(
        title: 'Learning Centre',
        subtitle: 'Lessons, progress tracker, quiz & legal glossary',
      ),
    ];

    return MaterialApp(
      title: 'Buywise',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 720;
          return Scaffold(
            appBar: AppBar(
              title: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.shield_outlined, size: 22),
                  SizedBox(width: 8),
                  Text('Buywise', style: TextStyle(fontWeight: FontWeight.w700)),
                ],
              ),
              actions: [
                IconButton(
                  tooltip: 'Switch theme',
                  onPressed: _cycleThemeMode,
                  icon: Icon(_themeIcon),
                ),
              ],
            ),
            body: Row(
              children: [
                if (isWide)
                  NavigationRail(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (i) => setState(() => _selectedIndex = i),
                    labelType: NavigationRailLabelType.all,
                    destinations: destinations
                        .map(
                          (d) => NavigationRailDestination(
                            icon: d.icon,
                            selectedIcon: d.selectedIcon,
                            label: Text(d.label),
                          ),
                        )
                        .toList(),
                  ),
                Expanded(
                  child: IndexedStack(
                    index: _selectedIndex,
                    children: pages,
                  ),
                ),
              ],
            ),
            bottomNavigationBar: isWide
                ? null
                : NavigationBar(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (i) => setState(() => _selectedIndex = i),
                    destinations: destinations,
                  ),
          );
        },
      ),
    );
  }
}

class _ShellPlaceholder extends StatelessWidget {
  const _ShellPlaceholder({
    required this.title,
    required this.subtitle,
    this.onNavigate,
  });

  final String title;
  final String subtitle;
  final ValueChanged<int>? onNavigate;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(subtitle, textAlign: TextAlign.center),
            if (onNavigate != null) ...[
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => onNavigate!(1),
                child: const Text('Explore Rights'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
