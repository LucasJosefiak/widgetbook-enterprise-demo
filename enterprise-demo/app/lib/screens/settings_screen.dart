import 'package:shadcn_flutter/shadcn_flutter.dart';

class SettingsItem {
  final IconData icon;
  final String title;
  final String? subtitle;
  final SettingsTrailing trailing;

  const SettingsItem({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing = const SettingsTrailing.chevron(),
  });
}

sealed class SettingsTrailing {
  const SettingsTrailing();
  const factory SettingsTrailing.chevron() = _ChevronTrailing;
  const factory SettingsTrailing.switchControl({bool value}) = _SwitchTrailing;
  const factory SettingsTrailing.badge({required String text}) = _BadgeTrailing;
}

class _ChevronTrailing extends SettingsTrailing {
  const _ChevronTrailing();
}

class _SwitchTrailing extends SettingsTrailing {
  final bool value;
  const _SwitchTrailing({this.value = false});
}

class _BadgeTrailing extends SettingsTrailing {
  final String text;
  const _BadgeTrailing({required this.text});
}

class SettingsScreen extends StatefulWidget {
  final String userName;
  final String email;
  final VoidCallback? onBack;
  final VoidCallback? onSignOut;
  final ValueChanged<bool>? onDarkModeChanged;
  final bool isDarkMode;
  final int selectedNavIndex;
  final ValueChanged<int>? onNavTap;

  const SettingsScreen({
    super.key,
    this.userName = 'Alex Johnson',
    this.email = 'alex@example.com',
    this.onBack,
    this.onSignOut,
    this.onDarkModeChanged,
    this.isDarkMode = false,
    this.selectedNavIndex = 4,
    this.onNavTap,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _biometricLogin = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final preferences = [
      SettingsItem(
        icon: LucideIcons.sun,
        title: 'Dark Mode',
        subtitle: 'Switch to dark theme',
        trailing: SettingsTrailing.switchControl(value: widget.isDarkMode),
      ),
      SettingsItem(
        icon: LucideIcons.bell,
        title: 'Push Notifications',
        subtitle: 'Alerts for transactions',
        trailing: SettingsTrailing.switchControl(value: _pushNotifications),
      ),
      const SettingsItem(
        icon: LucideIcons.globe,
        title: 'Language',
        subtitle: 'English (US)',
      ),
      const SettingsItem(
        icon: LucideIcons.dollarSign,
        title: 'Currency',
        subtitle: 'USD (\$)',
      ),
    ];

    final security = [
      SettingsItem(
        icon: LucideIcons.lock,
        title: 'Biometric Login',
        subtitle: 'Face ID / Touch ID',
        trailing: SettingsTrailing.switchControl(value: _biometricLogin),
      ),
      const SettingsItem(
        icon: LucideIcons.shield,
        title: 'Two-Factor Auth',
        subtitle: 'Extra security layer',
        trailing: SettingsTrailing.badge(text: 'Active'),
      ),
      const SettingsItem(
        icon: LucideIcons.keyRound,
        title: 'Change Password',
        subtitle: 'Last changed 30 days ago',
      ),
    ];

    const support = [
      SettingsItem(
        icon: LucideIcons.circleHelp,
        title: 'Help Center',
      ),
      SettingsItem(
        icon: LucideIcons.messageSquare,
        title: 'Contact Us',
      ),
    ];

    return Scaffold(
      headers: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Button(
                style: ButtonStyle.ghost(density: ButtonDensity.compact),
                onPressed: () { widget.onBack?.call(); },
                child: const Icon(LucideIcons.arrowLeft),
              ),
              const Text(
                'Settings',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 40),
            ],
          ),
        ),
      ],
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildProfile(context, theme),
                  const Gap(24),
                  _buildSettingsGroup(context, theme, 'Preferences', preferences),
                  const Gap(24),
                  _buildSettingsGroup(context, theme, 'Security', security),
                  const Gap(24),
                  _buildSettingsGroup(context, theme, 'Support', support),
                  const Gap(24),
                  _buildSignOut(context, theme),
                  const Gap(32),
                ],
              ),
            ),
          ),
          _buildBottomNav(context, theme),
        ],
      ),
    );
  }

  Widget _buildProfile(BuildContext context, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Avatar(
            initials: Avatar.getInitials(widget.userName),
            backgroundColor: theme.colorScheme.primary,
            size: 64,
          ),
          const Gap(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.userName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  widget.email,
                  style: TextStyle(
                    fontSize: 14,
                    color: theme.colorScheme.mutedForeground,
                  ),
                ),
              ],
            ),
          ),
          SecondaryBadge(child: const Text('Pro')),
        ],
      ),
    );
  }

  Widget _buildSettingsGroup(
    BuildContext context,
    ThemeData theme,
    String title,
    List<SettingsItem> items,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.mutedForeground,
              letterSpacing: 0.5,
            ),
          ),
          const Gap(8),
          Card(
            padding: EdgeInsets.zero,
            child: Column(
              children: items.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                return Column(
                  children: [
                    if (index > 0) const Divider(indent: 64),
                    _buildSettingsItemRow(context, theme, item),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItemRow(
    BuildContext context,
    ThemeData theme,
    SettingsItem item,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: theme.colorScheme.secondary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(item.icon, size: 18, color: theme.colorScheme.secondaryForeground),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (item.subtitle != null)
                  Text(
                    item.subtitle!,
                    style: TextStyle(
                      fontSize: 12,
                      color: theme.colorScheme.mutedForeground,
                    ),
                  ),
              ],
            ),
          ),
          _buildTrailing(context, theme, item),
        ],
      ),
    );
  }

  Widget _buildTrailing(
    BuildContext context,
    ThemeData theme,
    SettingsItem item,
  ) {
    final trailing = item.trailing;
    return switch (trailing) {
      _ChevronTrailing() => Icon(
          LucideIcons.chevronRight,
          size: 16,
          color: theme.colorScheme.mutedForeground,
        ),
      _SwitchTrailing(value: final v) => Switch(
          value: v,
          onChanged: (newValue) {
            if (item.title == 'Dark Mode') {
              widget.onDarkModeChanged?.call(newValue);
            } else if (item.title == 'Push Notifications') {
              setState(() {
                _pushNotifications = newValue;
              });
            } else if (item.title == 'Biometric Login') {
              setState(() {
                _biometricLogin = newValue;
              });
            }
          },
        ),
      _BadgeTrailing(text: final t) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            PrimaryBadge(child: Text(t)),
            const Gap(8),
            Icon(
              LucideIcons.chevronRight,
              size: 16,
              color: theme.colorScheme.mutedForeground,
            ),
          ],
        ),
    };
  }

  Widget _buildSignOut(BuildContext context, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        child: Button(
          style: ButtonStyle.destructive(density: ButtonDensity.comfortable),
          onPressed: () { widget.onSignOut?.call(); },
          child: const Center(child: Text('Sign Out')),
        ),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context, ThemeData theme) {
    return NavigationBar(
      alignment: NavigationBarAlignment.spaceEvenly,
      selectedKey: ValueKey(widget.selectedNavIndex),
      onSelected: (key) { widget.onNavTap?.call((key as ValueKey<int>).value); },
      children: [
        NavigationItem(key: const ValueKey(0), label: const Text('Home'), child: const Icon(LucideIcons.house)),
        NavigationItem(key: const ValueKey(1), label: const Text('Cards'), child: const Icon(LucideIcons.creditCard)),
        NavigationItem(key: const ValueKey(2), label: const Text('Pay'), child: const Icon(LucideIcons.circlePlus)),
        NavigationItem(key: const ValueKey(3), label: const Text('Budget'), child: const Icon(LucideIcons.chartBar)),
        NavigationItem(key: const ValueKey(4), label: const Text('Profile'), child: const Icon(LucideIcons.user)),
      ],
    );
  }
}
