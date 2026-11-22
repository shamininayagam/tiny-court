import '../../ui.dart';
import '../cases/my_cases_tab.dart';
import '../home/home_tab.dart';
import '../profile/profile_tab.dart';
import '../settings/settings_tab.dart';

/// Root navigation screen managing the 4 bottom navigation tabs matching the UI mockup.
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final strings = context.strings;

    final List<Widget> tabs = [
      HomeTab(
        onOpenProfile: () {
          setState(() => _currentIndex = 3);
        },
      ),
      const MyCasesTab(),
      const SettingsTab(),
      ProfileTab(
        onBack: () {
          setState(() => _currentIndex = 0);
        },
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: tabs,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: colors.surface1,
          border: Border(top: BorderSide(color: colors.hairline, width: 1.0)),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex > 2 ? 0 : _currentIndex,
          backgroundColor: colors.surface1,
          indicatorColor: colors.burgundy.withValues(alpha: 0.15),
          elevation: 0,
          onDestinationSelected: (index) {
            setState(() => _currentIndex = index);
          },
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.home_outlined, color: colors.text3),
              selectedIcon: Icon(Icons.home, color: colors.burgundy),
              label: strings.tabHome,
            ),
            NavigationDestination(
              icon: Icon(Icons.balance_outlined, color: colors.text3),
              selectedIcon: Icon(Icons.balance, color: colors.burgundy),
              label: strings.tabCases,
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined, color: colors.text3),
              selectedIcon: Icon(Icons.settings, color: colors.burgundy),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
