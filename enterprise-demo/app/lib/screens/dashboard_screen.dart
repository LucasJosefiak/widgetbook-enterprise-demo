import 'package:shadcn_flutter/shadcn_flutter.dart';

class TransactionItem {
  final String title;
  final String subtitle;
  final String amount;
  final bool isPositive;
  final IconData icon;

  const TransactionItem({
    required this.title,
    required this.subtitle,
    required this.amount,
    this.isPositive = false,
    required this.icon,
  });
}

class SpendingCategory {
  final String name;
  final double amount;
  final double budget;
  final Color? color;

  const SpendingCategory({
    required this.name,
    required this.amount,
    required this.budget,
    this.color,
  });

  double get progress => (amount / budget).clamp(0.0, 1.0);
}

class DashboardScreen extends StatelessWidget {
  final String userName;
  final double totalBalance;
  final double checkingBalance;
  final double savingsBalance;
  final double monthlyChange;
  final List<SpendingCategory> spendingCategories;
  final List<TransactionItem> recentTransactions;
  final int selectedNavIndex;
  final VoidCallback? onSendPressed;
  final VoidCallback? onSeeAllTransactions;
  final ValueChanged<int>? onNavTap;

  const DashboardScreen({
    super.key,
    this.userName = 'Alex Johnson',
    this.totalBalance = 24562.80,
    this.checkingBalance = 18240.50,
    this.savingsBalance = 6322.30,
    this.monthlyChange = 2.4,
    this.spendingCategories = const [
      SpendingCategory(
        name: 'Food',
        amount: 842,
        budget: 1000,
      ),
      SpendingCategory(
        name: 'Transport',
        amount: 524,
        budget: 600,
      ),
      SpendingCategory(
        name: 'Shopping',
        amount: 698,
        budget: 800,
      ),
      SpendingCategory(
        name: 'Bills',
        amount: 1184,
        budget: 1200,
      ),
    ],
    this.recentTransactions = const [
      TransactionItem(
        title: 'Starbucks Coffee',
        subtitle: 'Today, 8:30 AM',
        amount: '-\$5.40',
        icon: LucideIcons.coffee,
      ),
      TransactionItem(
        title: 'Salary Deposit',
        subtitle: 'Yesterday',
        amount: '+\$4,200.00',
        isPositive: true,
        icon: LucideIcons.banknote,
      ),
      TransactionItem(
        title: 'Whole Foods Market',
        subtitle: 'Yesterday',
        amount: '-\$86.32',
        icon: LucideIcons.shoppingCart,
      ),
      TransactionItem(
        title: 'Netflix Subscription',
        subtitle: 'Mar 10',
        amount: '-\$15.99',
        icon: LucideIcons.film,
      ),
      TransactionItem(
        title: 'Transfer to Sarah',
        subtitle: 'Mar 9',
        amount: '-\$250.00',
        icon: LucideIcons.sendHorizontal,
      ),
    ],
    this.selectedNavIndex = 0,
    this.onSendPressed,
    this.onSeeAllTransactions,
    this.onNavTap,
  });

  String _formatCurrency(double value) {
    final parts = value.toStringAsFixed(2).split('.');
    final intPart = parts[0];
    final decPart = parts[1];
    final buffer = StringBuffer();
    for (int i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(intPart[i]);
    }
    return '\$$buffer.$decPart';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context, theme),
                  const Gap(16),
                  _buildBalanceCard(context, theme),
                  const Gap(20),
                  _buildQuickActions(context, theme),
                  const Gap(20),
                  _buildSpendingOverview(context, theme),
                  const Gap(20),
                  _buildRecentTransactions(context, theme),
                ],
              ),
            ),
          ),
          _buildBottomNav(context, theme),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good morning',
                style: TextStyle(
                  fontSize: 14,
                  color: theme.colorScheme.mutedForeground,
                ),
              ),
              Text(
                userName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Avatar(
            initials: Avatar.getInitials(userName),
            backgroundColor: theme.colorScheme.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceCard(BuildContext context, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Card(
        fillColor: theme.colorScheme.primary,
        filled: true,
        padding: const EdgeInsets.all(24),
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Total Balance',
              style: TextStyle(
                fontSize: 14,
                color: theme.colorScheme.primaryForeground.withValues(
                  alpha: 0.7,
                ),
              ),
            ),
            const Gap(4),
            Text(
              _formatCurrency(totalBalance),
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.primaryForeground,
                letterSpacing: -0.5,
              ),
            ),
            const Gap(4),
            Row(
              children: [
                Text(
                  '+${monthlyChange.toStringAsFixed(1)}%',
                  style: TextStyle(
                    fontSize: 14,
                    color: theme.colorScheme.chart2,
                  ),
                ),
                const Gap(6),
                Text(
                  'vs last month',
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.colorScheme.primaryForeground.withValues(
                      alpha: 0.6,
                    ),
                  ),
                ),
              ],
            ),
            const Gap(20),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Checking',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.colorScheme.primaryForeground.withValues(
                            alpha: 0.6,
                          ),
                        ),
                      ),
                      Text(
                        _formatCurrency(checkingBalance),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.primaryForeground,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1,
                  height: 32,
                  color: theme.colorScheme.primaryForeground.withValues(
                    alpha: 0.2,
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Savings',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.colorScheme.primaryForeground.withValues(
                            alpha: 0.6,
                          ),
                        ),
                      ),
                      Text(
                        _formatCurrency(savingsBalance),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.primaryForeground,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, ThemeData theme) {
    final actions = [
      (LucideIcons.sendHorizontal, 'Send'),
      (LucideIcons.arrowDownLeft, 'Receive'),
      (LucideIcons.creditCard, 'Cards'),
      (LucideIcons.ellipsis, 'More'),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children:
            actions.map((action) {
              return GestureDetector(
                onTap: action.$2 == 'Send' ? () { onSendPressed?.call(); } : null,
                child: Column(
                  children: [
                    Card(
                      fillColor: theme.colorScheme.secondary,
                      filled: true,
                      padding: const EdgeInsets.all(14),
                      borderRadius: BorderRadius.circular(12),
                      child: Icon(action.$1, size: 22),
                    ),
                    const Gap(6),
                    Text(
                      action.$2,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: theme.colorScheme.mutedForeground,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
      ),
    );
  }

  Widget _buildSpendingOverview(BuildContext context, ThemeData theme) {
    final totalSpent = spendingCategories.fold<double>(
      0,
      (sum, cat) => sum + cat.amount,
    );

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
                  "This Month's Spending",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                Text(
                  '\$${totalSpent.toStringAsFixed(0)}',
                  style: TextStyle(
                    fontSize: 14,
                    color: theme.colorScheme.mutedForeground,
                  ),
                ),
              ],
            ),
            const Gap(16),
            ...spendingCategories.asMap().entries.map(
              (entry) {
                final index = entry.key;
                final cat = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 80,
                        child: Text(
                          cat.name,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                      Expanded(
                        child: LinearProgressIndicator(
                          value: cat.progress,
                          color: cat.color ?? chartColors[index % chartColors.length],
                          minHeight: 8,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const Gap(12),
                      SizedBox(
                        width: 60,
                        child: Text(
                          '\$${cat.amount.toStringAsFixed(0)}',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: theme.colorScheme.mutedForeground,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentTransactions(BuildContext context, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Transactions',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              GestureDetector(
                onTap: () { onSeeAllTransactions?.call(); },
                child: Text(
                  'See All',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
          const Gap(12),
          ...recentTransactions.map(
            (tx) => _buildTransactionRow(context, theme, tx),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionRow(
    BuildContext context,
    ThemeData theme,
    TransactionItem tx,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: theme.colorScheme.secondary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(tx.icon, size: 18),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tx.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  tx.subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.colorScheme.mutedForeground,
                  ),
                ),
              ],
            ),
          ),
          Text(
            tx.amount,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color:
                  tx.isPositive
                      ? theme.colorScheme.chart2
                      : theme.colorScheme.foreground,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context, ThemeData theme) {
    return NavigationBar(
      alignment: NavigationBarAlignment.spaceEvenly,
      selectedKey: ValueKey(selectedNavIndex),
      onSelected: (key) { onNavTap?.call((key as ValueKey<int>).value); },
      children: [
        NavigationItem(
          key: const ValueKey(0),
          label: const Text('Home'),
          child: const Icon(LucideIcons.house),
        ),
        NavigationItem(
          key: const ValueKey(1),
          label: const Text('Cards'),
          child: const Icon(LucideIcons.creditCard),
        ),
        NavigationItem(
          key: const ValueKey(2),
          label: const Text('Pay'),
          child: const Icon(LucideIcons.circlePlus),
        ),
        NavigationItem(
          key: const ValueKey(3),
          label: const Text('Budget'),
          child: const Icon(LucideIcons.chartBar),
        ),
        NavigationItem(
          key: const ValueKey(4),
          label: const Text('Profile'),
          child: const Icon(LucideIcons.user),
        ),
      ],
    );
  }
}
