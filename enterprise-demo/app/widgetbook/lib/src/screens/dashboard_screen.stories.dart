import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:vault_app/screens/screens.dart';
import 'package:widgetbook/widgetbook.dart';

part 'dashboard_screen.stories.g.dart';

const meta = Meta<DashboardScreen>(
  path: 'screens',
);

final $Default = _Story(
  name: 'Default',
  args: _Args(
    userName: StringArg('Alex Johnson'),
    totalBalance: DoubleArg(
      24562.80,
      style: SliderDoubleArgStyle(min: 0, max: 100000, divisions: 100),
    ),
    checkingBalance: DoubleArg(
      18240.50,
      style: SliderDoubleArgStyle(min: 0, max: 50000, divisions: 100),
    ),
    savingsBalance: DoubleArg(
      6322.30,
      style: SliderDoubleArgStyle(min: 0, max: 50000, divisions: 100),
    ),
    monthlyChange: DoubleArg(
      2.4,
      style: SliderDoubleArgStyle(min: -10, max: 10, divisions: 40),
    ),
    selectedNavIndex: Arg.fixed(0),
    spendingCategories: Arg.fixed(const [
      SpendingCategory(name: 'Food', amount: 842, budget: 1000),
      SpendingCategory(name: 'Transport', amount: 524, budget: 600),
      SpendingCategory(name: 'Shopping', amount: 698, budget: 800),
      SpendingCategory(name: 'Bills', amount: 1184, budget: 1200),
    ]),
    recentTransactions: Arg.fixed(const [
      TransactionItem(
        title: 'Starbucks Coffee', subtitle: 'Today, 8:30 AM', amount: '-\$5.40',
        icon: LucideIcons.coffee,
      ),
      TransactionItem(
        title: 'Salary Deposit', subtitle: 'Yesterday', amount: '+\$4,200.00',
        isPositive: true, icon: LucideIcons.banknote,
      ),
      TransactionItem(
        title: 'Whole Foods Market', subtitle: 'Yesterday', amount: '-\$86.32',
        icon: LucideIcons.shoppingCart,
      ),
    ]),
  ),
);
