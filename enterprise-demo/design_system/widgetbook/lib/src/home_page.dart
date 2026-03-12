import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class DesignSystemHomePage extends StatelessWidget {
  const DesignSystemHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

              // Hero
              Text(
                'shadcn/flutter',
                style: theme.textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Design System',
                style: theme.textTheme.displaySmall?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'A comprehensive, accessible, and themeable component library for Flutter — '
                'inspired by shadcn/ui, built for production.',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colorScheme.onSurface.withAlpha(160),
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _LinkButton(
                    icon: Icons.open_in_new,
                    label: 'Figma Design System',
                    url: 'https://www.figma.com/design/lvZlWBrKcP36TjrEHBmY97/Design-System?node-id=272-27980',
                    theme: theme,
                  ),
                  _LinkButton(
                    icon: Icons.menu_book_outlined,
                    label: 'Widgetbook Docs',
                    url: 'https://docs.widgetbook.io',
                    theme: theme,
                  ),
                ],
              ),

              const SizedBox(height: 48),

              // What is this
              _SectionTitle('What is this?', theme),
              const SizedBox(height: 12),
              Text(
                'This Widgetbook is the living catalog of every component in the '
                'shadcn/flutter design system. Each component is documented with '
                'interactive controls (Args) so you can explore every variant, '
                'size, color, and state — without writing a single line of code.',
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
              ),

              const SizedBox(height: 40),

              // Featured components
              _SectionTitle('Featured components', theme),
              const SizedBox(height: 8),
              Text(
                'Explore these components to see the power of Widgetbook — '
                'interactive Args, live previews, and instant theme switching.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurface.withAlpha(160),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              const _FeaturedComponentCard(
                icon: Icons.account_circle_outlined,
                title: 'Avatar',
                path: 'components / display / Avatar',
                description:
                    'A versatile avatar component for displaying user profile '
                    'images or initials. Customize size, color, border radius, '
                    'and add status badges with configurable positioning.',
                highlights: [
                  'Initials with auto-generation from usernames',
                  'Size slider from 16px to 200px',
                  'Status badge with alignment control',
                  'Background color picker',
                ],
              ),
              const SizedBox(height: 12),
              const _FeaturedComponentCard(
                icon: Icons.smart_button_outlined,
                title: 'Button',
                path: 'components / control / Button',
                description:
                    'The foundational interactive element of the design system. '
                    'Switch between 6 visual variants — Primary, Secondary, '
                    'Outline, Ghost, Link, and Destructive — all from a single dropdown.',
                highlights: [
                  'Live variant switcher (6 styles)',
                  'Enabled/disabled toggle',
                  'Icon + label combinations',
                  'Full theme integration',
                ],
              ),
              const SizedBox(height: 12),
              const _FeaturedComponentCard(
                icon: Icons.calendar_month_outlined,
                title: 'Calendar',
                path: 'components / display / Calendar',
                description:
                    'A rich, interactive date picker supporting multiple selection '
                    'modes. Click dates in the live preview to see single, range, '
                    'and multi-select behavior — all controlled via Args.',
                highlights: [
                  'Selection mode switcher (single, range, multi)',
                  'Fully interactive date picking in preview',
                  'State management built into the story',
                  'Leap year and month boundary handling',
                ],
              ),

              const SizedBox(height: 40),

              // Why this design system
              _SectionTitle('Why this design system?', theme),
              const SizedBox(height: 16),
              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _FeatureCard(
                      icon: Icons.palette_outlined,
                      title: 'Fully Themeable',
                      description:
                          'Light and dark themes out of the box. Every color, '
                          'radius, and density setting flows through the theme '
                          'system — change once, update everywhere.',
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: _FeatureCard(
                      icon: Icons.widgets_outlined,
                      title: '275+ Components',
                      description:
                          'From buttons and inputs to calendars, data tables, '
                          'color pickers, and navigation bars. Everything you '
                          'need to build complex UIs.',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _FeatureCard(
                      icon: Icons.accessibility_new_outlined,
                      title: 'Accessible',
                      description:
                          'Keyboard navigation, focus management, and screen '
                          'reader support built into every component. '
                          'Accessibility is not an afterthought.',
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: _FeatureCard(
                      icon: Icons.token_outlined,
                      title: 'Design Tokens',
                      description:
                          'Colors, typography, spacing, and border radius are '
                          'all driven by a consistent token system. No magic '
                          'numbers, no hardcoded values.',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // How to use
              _SectionTitle('How to use this design system', theme),
              const SizedBox(height: 16),
              _Step(
                number: '1',
                title: 'Browse components',
                description:
                    'Use the navigation panel on the left to explore components '
                    'by category: Control, Display, Form, Layout, Menu, '
                    'Navigation, Overlay, and more.',
                theme: theme,
              ),
              _Step(
                number: '2',
                title: 'Try the interactive Args',
                description:
                    'Each component has adjustable Args (knobs) in the panel '
                    'on the right. Change text, colors, sizes, and variants '
                    'to see how the component responds.',
                theme: theme,
              ),
              _Step(
                number: '3',
                title: 'Switch themes and viewports',
                description:
                    'Use the addons bar at the top to toggle between Light '
                    'and Dark themes, switch viewports (iPhone 13, desktop), '
                    'and change locale.',
                theme: theme,
              ),
              _Step(
                number: '4',
                title: 'Use only design system components',
                description:
                    'When building screens, always use components from this '
                    'catalog. Never use raw Material widgets when a shadcn '
                    'equivalent exists. This ensures visual consistency '
                    'across the entire app.',
                theme: theme,
              ),
              _Step(
                number: '5',
                title: 'Use only design system tokens',
                description:
                    'Colors, typography, and spacing should always come from '
                    'the theme — not hardcoded hex values or arbitrary numbers. '
                    'This makes theming and maintenance effortless.',
                theme: theme,
              ),

              const SizedBox(height: 40),

              // Component categories
              _SectionTitle('Component categories', theme),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: const [
                  _CategoryChip('Control', '24 components'),
                  _CategoryChip('Display', '34 components'),
                  _CategoryChip('Form', '72 components'),
                  _CategoryChip('Layout', '62 components'),
                  _CategoryChip('Menu', '20 components'),
                  _CategoryChip('Navigation', '23 components'),
                  _CategoryChip('Overlay', '18 components'),
                  _CategoryChip('Chart', '1 component'),
                  _CategoryChip('Icon', '2 components'),
                  _CategoryChip('Text', '1 component'),
                ],
              ),

              const SizedBox(height: 40),

              // Tokens overview
              _SectionTitle('Token system', theme),
              const SizedBox(height: 16),
              Table(
                border: TableBorder.all(
                  color: colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(8),
                ),
                columnWidths: const {
                  0: FlexColumnWidth(1),
                  1: FlexColumnWidth(2),
                },
                children: [
                  _tableRow('Colors', 'ColorSchemes.lightZinc, ColorSchemes.darkZinc, '
                      'and 14+ pre-built color schemes', theme),
                  _tableRow('Typography', 'GeistSans and GeistMono font families '
                      'with full weight range (100-900)', theme),
                  _tableRow('Spacing', 'Density-aware gap system via gap() '
                      'and density providers', theme),
                  _tableRow('Border Radius', 'Theme-controlled radius values '
                      '(ThemeData.radius)', theme),
                  _tableRow('Icons', 'Radix Icons, Bootstrap Icons, and Lucide Icons '
                      'icon sets', theme),
                ],
              ),

              const SizedBox(height: 40),

              // Credits
              _SectionTitle('Credits', theme),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest.withAlpha(40),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: colorScheme.outlineVariant),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'This demo app and its design system are inspired by '
                      'flutter-shadcn-ui by nank1ro — a beautiful, open-source '
                      'Flutter implementation of shadcn/ui components.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        height: 1.6,
                        color: colorScheme.onSurface.withAlpha(180),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _LinkButton(
                      icon: Icons.code,
                      label: 'flutter-shadcn-ui on GitHub',
                      url: 'https://github.com/nank1ro/flutter-shadcn-ui',
                      theme: theme,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 64),

              // Footer
              Center(
                child: Text(
                  'Select a component from the sidebar to get started.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface.withAlpha(100),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  static TableRow _tableRow(String token, String description, ThemeData theme) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            token,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            description,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withAlpha(160),
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text, this.theme);

  final String text;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: theme.textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 28, color: colorScheme.primary),
          const SizedBox(height: 12),
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withAlpha(160),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.number,
    required this.title,
    required this.description,
    required this.theme,
  });

  final String number;
  final String title;
  final String description;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: colorScheme.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(
              number,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface.withAlpha(160),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LinkButton extends StatelessWidget {
  const _LinkButton({
    required this.icon,
    required this.label,
    required this.url,
    required this.theme,
  });

  final IconData icon;
  final String label;
  final String url;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final colorScheme = theme.colorScheme;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => launchUrl(Uri.parse(url)),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest.withAlpha(60),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: colorScheme.outlineVariant),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: colorScheme.primary),
              const SizedBox(width: 10),
              Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeaturedComponentCard extends StatelessWidget {
  const _FeaturedComponentCard({
    required this.icon,
    required this.title,
    required this.path,
    required this.description,
    required this.highlights,
  });

  final IconData icon;
  final String title;
  final String path;
  final String description;
  final List<String> highlights;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withAlpha(20),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 20, color: colorScheme.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      path,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withAlpha(180),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: highlights
                .map(
                  (h) => Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color:
                          colorScheme.surfaceContainerHighest.withAlpha(80),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      h,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurface.withAlpha(160),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip(this.name, this.count);

  final String name;
  final String count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withAlpha(80),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            name,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            count,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurface.withAlpha(120),
            ),
          ),
        ],
      ),
    );
  }
}
