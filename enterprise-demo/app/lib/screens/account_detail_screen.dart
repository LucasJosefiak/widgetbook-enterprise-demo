import 'package:shadcn_flutter/shadcn_flutter.dart';

class AccountDetailScreen extends StatefulWidget {
  final String accountName;
  final double balance;
  final String accountNumber;
  final String selectedFilter;
  final List<TransactionGroup> transactionGroups;
  final int selectedNavIndex;
  final VoidCallback? onBack;
  final VoidCallback? onSendPressed;
  final ValueChanged<int>? onNavTap;

  const AccountDetailScreen({
    super.key,
    this.accountName = 'Checking Account',
    this.balance = 18240.50,
    this.accountNumber = '**** **** **** 4829',
    this.selectedFilter = 'All',
    this.selectedNavIndex = 0,
    this.transactionGroups = const [
      TransactionGroup(label: 'Today', transactions: [
        AccountTransaction(
          title: 'Starbucks Coffee',
          subtitle: '8:30 AM · Food & Drink',
          amount: '-\$5.40',
          icon: LucideIcons.coffee,
        ),
        AccountTransaction(
          title: 'Uber Trip',
          subtitle: '7:15 AM · Transport',
          amount: '-\$18.50',
          icon: LucideIcons.car,
        ),
      ]),
      TransactionGroup(label: 'Yesterday', transactions: [
        AccountTransaction(
          title: 'Salary Deposit',
          subtitle: 'Direct Deposit · Income',
          amount: '+\$4,200.00',
          isPositive: true,
          icon: LucideIcons.banknote,
        ),
        AccountTransaction(
          title: 'Whole Foods Market',
          subtitle: '2:15 PM · Groceries',
          amount: '-\$86.32',
          icon: LucideIcons.shoppingCart,
        ),
      ]),
      TransactionGroup(label: 'March 10', transactions: [
        AccountTransaction(
          title: 'Netflix Subscription',
          subtitle: 'Recurring · Entertainment',
          amount: '-\$15.99',
          icon: LucideIcons.film,
        ),
        AccountTransaction(
          title: 'Electric Bill',
          subtitle: 'Recurring · Utilities',
          amount: '-\$124.50',
          icon: LucideIcons.zap,
        ),
      ]),
    ],
    this.onBack,
    this.onSendPressed,
    this.onNavTap,
  });

  @override
  State<AccountDetailScreen> createState() => _AccountDetailScreenState();
}

class _AccountDetailScreenState extends State<AccountDetailScreen> {
  late String _selectedFilter;

  @override
  void initState() {
    super.initState();
    _selectedFilter = widget.selectedFilter;
  }

  @override
  void didUpdateWidget(covariant AccountDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedFilter != widget.selectedFilter) {
      _selectedFilter = widget.selectedFilter;
    }
  }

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
              Text(
                widget.accountName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Button(
                style: ButtonStyle.ghost(density: ButtonDensity.compact),
                onPressed: () {},
                child: const Icon(LucideIcons.ellipsis),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAccountHeader(context, theme),
                  const Gap(16),
                  _buildActionButtons(context, theme),
                  const Gap(16),
                  _buildSearch(context, theme),
                  const Gap(12),
                  _buildFilters(context, theme),
                  const Gap(8),
                  _buildTransactionList(context, theme),
                ],
              ),
            ),
          ),
          _buildBottomNav(context, theme),
        ],
      ),
    );
  }

  Widget _buildAccountHeader(BuildContext context, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Available Balance',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.mutedForeground,
              letterSpacing: 0.5,
            ),
          ),
          const Gap(4),
          Text(
            _formatCurrency(widget.balance),
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
            ),
          ),
          const Gap(4),
          Text(
            widget.accountNumber,
            style: TextStyle(
              fontSize: 12,
              fontFamily: 'GeistMono',
              color: theme.colorScheme.mutedForeground,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: Button(
              style: ButtonStyle.primary(),
              onPressed: () { widget.onSendPressed?.call(); },
              leading: const Icon(LucideIcons.plus, size: 16),
              child: const Text('Send'),
            ),
          ),
          const Gap(8),
          Expanded(
            child: Button(
              style: ButtonStyle.outline(),
              onPressed: () {},
              leading: const Icon(LucideIcons.arrowUp, size: 16),
              child: const Text('Request'),
            ),
          ),
          const Gap(8),
          Button(
            style: ButtonStyle.outline(),
            onPressed: () {},
            child: const Icon(LucideIcons.download, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _buildSearch(BuildContext context, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        placeholder: const Text('Search transactions...'),
        features: const [
          InputLeadingFeature(Icon(LucideIcons.search, size: 16)),
        ],
      ),
    );
  }

  Widget _buildFilters(BuildContext context, ThemeData theme) {
    final filters = ['All', 'Income', 'Expenses', 'Transfers', 'Recurring'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: filters.map((filter) {
          final isActive = filter == _selectedFilter;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Button(
              style: isActive
                  ? ButtonStyle.primary(density: ButtonDensity.compact, size: ButtonSize.small)
                  : ButtonStyle.outline(density: ButtonDensity.compact, size: ButtonSize.small),
              onPressed: () {
                setState(() {
                  _selectedFilter = filter;
                });
              },
              child: Text(filter),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTransactionList(BuildContext context, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widget.transactionGroups.map((group) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Text(
                group.label.toUpperCase(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.mutedForeground,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            ...group.transactions.map(
              (tx) => _buildTransactionRow(context, theme, tx),
            ),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildTransactionRow(
    BuildContext context,
    ThemeData theme,
    AccountTransaction tx,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                tx.amount,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: tx.isPositive
                      ? theme.colorScheme.chart2
                      : theme.colorScheme.foreground,
                ),
              ),
              Text(
                tx.isPositive ? 'Credit' : 'Debit',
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

class AccountTransaction {
  final String title;
  final String subtitle;
  final String amount;
  final bool isPositive;
  final IconData icon;

  const AccountTransaction({
    required this.title,
    required this.subtitle,
    required this.amount,
    this.isPositive = false,
    required this.icon,
  });
}

class TransactionGroup {
  final String label;
  final List<AccountTransaction> transactions;

  const TransactionGroup({
    required this.label,
    required this.transactions,
  });
}
