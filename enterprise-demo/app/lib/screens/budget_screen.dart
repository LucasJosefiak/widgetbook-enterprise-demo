import 'package:shadcn_flutter/shadcn_flutter.dart';

class BudgetCategory {
  final String name;
  final double spent;
  final double budget;
  final Color? color;

  const BudgetCategory({
    required this.name,
    required this.spent,
    required this.budget,
    this.color,
  });

  double get progress => (spent / budget).clamp(0.0, 1.0);
  bool get isOverBudget => spent >= budget * 0.95;
}

class BudgetScreen extends StatelessWidget {
  final String month;
  final double totalSpent;
  final double totalBudget;
  final List<BudgetCategory> categories;
  final int selectedNavIndex;
  final ValueChanged<int>? onNavTap;

  const BudgetScreen({
    super.key,
    this.month = 'March 2026',
    this.totalSpent = 3248,
    this.totalBudget = 3600,
    this.categories = const [
      BudgetCategory(
        name: 'Food & Dining',
        spent: 842,
        budget: 1000,
      ),
      BudgetCategory(
        name: 'Transport',
        spent: 524,
        budget: 600,
      ),
      BudgetCategory(
        name: 'Shopping',
        spent: 698,
        budget: 800,
      ),
      BudgetCategory(
        name: 'Bills & Utilities',
        spent: 1184,
        budget: 1200,
      ),
    ],
    this.selectedNavIndex = 3,
    this.onNavTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      headers: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Budget',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              Button(
                style: ButtonStyle.outline(density: ButtonDensity.compact, size: ButtonSize.small),
                onPressed: () {},
                leading: const Icon(LucideIcons.plus, size: 14),
                child: const Text('New Budget'),
              ),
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
                  const Gap(8),
                  _buildMonthSelector(context, theme),
                  const Gap(20),
                  _buildDonutChart(context, theme),
                  const Gap(24),
                  _buildCategories(context, theme),
                  const Gap(16),
                  _buildInsight(context, theme),
                  const Gap(24),
                ],
              ),
            ),
          ),
          _buildBottomNav(context, theme),
        ],
      ),
    );
  }

  Widget _buildMonthSelector(BuildContext context, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Button(
          style: ButtonStyle.outline(density: ButtonDensity.compact),
          onPressed: () {},
          child: const Icon(LucideIcons.chevronLeft, size: 14),
        ),
        const Gap(16),
        Text(
          month,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const Gap(16),
        Button(
          style: ButtonStyle.outline(density: ButtonDensity.compact),
          onPressed: () {},
          child: const Icon(LucideIcons.chevronRight, size: 14),
        ),
      ],
    );
  }

  Widget _buildDonutChart(BuildContext context, ThemeData theme) {
    final progress = (totalSpent / totalBudget).clamp(0.0, 1.0);

    return SizedBox(
      width: 180,
      height: 180,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 180,
            height: 180,
            child: CircularProgressIndicator(
              value: progress,
              color: theme.colorScheme.primary,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Spent',
                style: TextStyle(
                  fontSize: 12,
                  color: theme.colorScheme.mutedForeground,
                ),
              ),
              Text(
                '\$${totalSpent.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'of \$${totalBudget.toStringAsFixed(0)}',
                style: TextStyle(
                  fontSize: 12,
                  color: theme.colorScheme.mutedForeground,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategories(BuildContext context, ThemeData theme) {
    final chartColors = [
      theme.colorScheme.chart1,
      theme.colorScheme.chart2,
      theme.colorScheme.chart3,
      theme.colorScheme.chart4,
      theme.colorScheme.chart5,
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Card(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Categories',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                Text(
                  'Spent / Budget',
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.colorScheme.mutedForeground,
                  ),
                ),
              ],
            ),
            ...categories.asMap().entries.map(
              (entry) => _buildCategoryRow(context, theme, entry.value, entry.key, chartColors),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryRow(
    BuildContext context,
    ThemeData theme,
    BudgetCategory cat,
    int index,
    List<Color> chartColors,
  ) {
    final categoryColor = cat.color ?? chartColors[index % chartColors.length];

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: categoryColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      cat.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        style: DefaultTextStyle.of(context).style,
                        children: [
                          TextSpan(
                            text: '\$${cat.spent.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text: ' / \$${cat.budget.toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.colorScheme.mutedForeground,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Gap(6),
                LinearProgressIndicator(
                  value: cat.progress,
                  color: cat.isOverBudget
                      ? theme.colorScheme.destructive
                      : categoryColor,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInsight(BuildContext context, ThemeData theme) {
    final overBudgetCat = categories.where((c) => c.isOverBudget).firstOrNull;
    if (overBudgetCat == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Card(
        fillColor: theme.colorScheme.secondary,
        filled: true,
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: theme.colorScheme.secondary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                LucideIcons.triangleAlert,
                size: 18,
                color: theme.colorScheme.chart5,
              ),
            ),
            const Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Budget almost reached',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Gap(2),
                  Text(
                    "You've spent ${(overBudgetCat.progress * 100).toStringAsFixed(0)}% of your ${overBudgetCat.name} budget. Consider adjusting your limit for next month.",
                    style: TextStyle(
                      fontSize: 12,
                      color: theme.colorScheme.mutedForeground,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context, ThemeData theme) {
    return NavigationBar(
      alignment: NavigationBarAlignment.spaceEvenly,
      selectedKey: ValueKey(selectedNavIndex),
      onSelected: (key) { onNavTap?.call((key as ValueKey<int>).value); },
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
