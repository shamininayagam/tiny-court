import '../../model/app_settings.dart';
import '../../provider/app_providers.dart';
import '../../ui.dart';

/// Settings and preferences tab for Tiny Court.
class SettingsTab extends AppConsumerStatefulWidget {
  const SettingsTab({super.key});

  @override
  SettingsTabState createState() => SettingsTabState();
}

class SettingsTabState extends AppConsumerState<SettingsTab> {
  late AppSettings _settings;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  void _loadSettings() {
    final repo = ref.read(appRepositoryProvider);
    setState(() {
      _settings = repo.settingsService.getSettings();
    });
  }

  Future<void> _onToggleSound(bool value) async {
    final repo = ref.read(appRepositoryProvider);
    await repo.settingsService.setSoundEnabled(value);
    _loadSettings();
  }

  Future<void> _onToggleHaptics(bool value) async {
    final repo = ref.read(appRepositoryProvider);
    await repo.settingsService.setHapticsEnabled(value);
    _loadSettings();
  }

  Future<void> _onToggleDarkTheme(bool value) async {
    final repo = ref.read(appRepositoryProvider);
    await repo.settingsService.setThemePreference(value ? 'dark' : 'light');
    _loadSettings();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final strings = context.strings;

    return Scaffold(
      backgroundColor: colors.bg,
      appBar: AppBar(
        title: AppText(
          'Courtroom Settings',
          style: AppTextStyle.titleMedium,
          fontWeight: FontWeight.w800,
          color: colors.darkBrown,
        ),
        backgroundColor: colors.bg,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: AppSpacing.screenGutter,
          children: [
            AppText(
              'Customize your courtroom experience.',
              style: AppTextStyle.caption,
              color: colors.text2,
            ),
            const SizedBox(height: AppSpacing.base),

            // Section 1: Experience Preferences
            _SettingsSectionHeader(title: 'Experience Preferences'),
            const SizedBox(height: AppSpacing.s),
            _SettingsToggleTile(
              icon: Icons.volume_up_outlined,
              label: strings.settingsSoundEffects,
              value: _settings.soundEnabled,
              onChanged: _onToggleSound,
            ),
            const SizedBox(height: AppSpacing.s),
            _SettingsToggleTile(
              icon: Icons.vibration_outlined,
              label: strings.settingsHaptics,
              value: _settings.hapticsEnabled,
              onChanged: _onToggleHaptics,
            ),
            const SizedBox(height: AppSpacing.s),
            _SettingsToggleTile(
              icon: Icons.notifications_none_outlined,
              label: 'Notifications',
              value: _settings.themePreference == 'dark',
              onChanged: _onToggleDarkTheme,
            ),
            const SizedBox(height: AppSpacing.l),

            // Section 2: Appearance
            _SettingsSectionHeader(title: 'Appearance'),
            const SizedBox(height: AppSpacing.s),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.base, vertical: 12.0),
              decoration: BoxDecoration(
                color: colors.surface1,
                borderRadius: BorderRadius.circular(16.0),
                border: Border.all(color: colors.hairline),
              ),
              child: Row(
                children: [
                  Icon(Icons.palette_outlined, size: 22, color: colors.burgundy),
                  const SizedBox(width: AppSpacing.base),
                  AppText(
                    'Theme',
                    style: AppTextStyle.bodyMedium,
                    color: colors.darkBrown,
                    fontWeight: FontWeight.w600,
                  ),
                  const Spacer(),
                  // Segmented control: Light | Dark | System
                  Container(
                    padding: const EdgeInsets.all(3.0),
                    decoration: BoxDecoration(
                      color: colors.surface2,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _ThemePill(
                          label: 'Light',
                          isSelected: _settings.themePreference != 'dark',
                          onTap: () => _onToggleDarkTheme(false),
                        ),
                        _ThemePill(
                          label: 'Dark',
                          isSelected: _settings.themePreference == 'dark',
                          onTap: () => _onToggleDarkTheme(true),
                        ),
                        _ThemePill(
                          label: 'System',
                          isSelected: false,
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.l),

            // Section 3: About Tiny Court
            _SettingsSectionHeader(title: 'About Tiny Court'),
            const SizedBox(height: AppSpacing.s),
            Container(
              decoration: BoxDecoration(
                color: colors.surface1,
                borderRadius: BorderRadius.circular(16.0),
                border: Border.all(color: colors.hairline),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.info_outline, color: colors.burgundy, size: 22),
                    title: AppText('Version 1.0.0', style: AppTextStyle.bodyMedium, color: colors.darkBrown),
                    trailing: Icon(Icons.chevron_right, size: 20, color: colors.text3),
                  ),
                  Divider(height: 1.0, color: colors.hairline),
                  ListTile(
                    leading: Icon(Icons.account_balance_outlined, color: colors.burgundy, size: 22),
                    title: AppText('About the App', style: AppTextStyle.bodyMedium, color: colors.darkBrown),
                    trailing: Icon(Icons.chevron_right, size: 20, color: colors.text3),
                  ),
                  Divider(height: 1.0, color: colors.hairline),
                  ListTile(
                    leading: Icon(Icons.favorite_border, color: colors.burgundy, size: 22),
                    title: AppText('Credits', style: AppTextStyle.bodyMedium, color: colors.darkBrown),
                    trailing: Icon(Icons.chevron_right, size: 20, color: colors.text3),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Bottom motto
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.balance, size: 16.0, color: colors.antiqueGold),
                const SizedBox(width: 8.0),
                AppText(
                  'Justice is served, one silly case at a time.',
                  style: AppTextStyle.caption,
                  color: colors.text2,
                  italic: true,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.base),
          ],
        ),
      ),
    );
  }
}

class _ThemePill extends StatelessWidget {
  const _ThemePill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
        decoration: BoxDecoration(
          color: isSelected ? colors.burgundy : Colors.transparent,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: AppText(
          label,
          style: AppTextStyle.caption,
          color: isSelected ? Colors.white : colors.text2,
          fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
        ),
      ),
    );
  }
}

class _SettingsSectionHeader extends StatelessWidget {
  const _SettingsSectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return AppText(
      title,
      style: AppTextStyle.label,
      color: colors.text2,
    );
  }
}

class _SettingsToggleTile extends StatelessWidget {
  const _SettingsToggleTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.base,
        vertical: AppSpacing.s,
      ),
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: colors.hairline),
      ),
      child: Row(
        children: [
          Icon(icon, size: 22, color: colors.burgundy),
          const SizedBox(width: AppSpacing.base),
          Expanded(
            child: AppText(
              label,
              style: AppTextStyle.bodyMedium,
              color: colors.darkBrown,
              fontWeight: FontWeight.w600,
            ),
          ),
          Switch.adaptive(
            value: value,
            activeTrackColor: colors.burgundy,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
