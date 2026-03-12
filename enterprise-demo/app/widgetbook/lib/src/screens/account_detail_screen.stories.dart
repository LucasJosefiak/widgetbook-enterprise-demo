import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:vault_app/screens/screens.dart';
import 'package:widgetbook/widgetbook.dart';

part 'account_detail_screen.stories.g.dart';

const meta = Meta<AccountDetailScreen>(
  path: 'screens',
);

final $Default = _Story(
  name: 'Default',
  args: _Args(
    accountName: StringArg('Checking Account'),
    balance: DoubleArg(
      18240.50,
      style: SliderDoubleArgStyle(min: 0, max: 50000, divisions: 100),
    ),
    accountNumber: StringArg('**** **** **** 4829'),
    selectedFilter: StringArg('All'),
    transactionGroups: Arg.fixed(const [
      TransactionGroup(label: 'Today', transactions: [
        AccountTransaction(
          title: 'Starbucks Coffee', subtitle: '8:30 AM · Food & Drink',
          amount: '-\$5.40', icon: LucideIcons.coffee,
        ),
        AccountTransaction(
          title: 'Uber Trip', subtitle: '7:15 AM · Transport',
          amount: '-\$18.50', icon: LucideIcons.car,
        ),
      ]),
      TransactionGroup(label: 'Yesterday', transactions: [
        AccountTransaction(
          title: 'Salary Deposit', subtitle: 'Direct Deposit · Income',
          amount: '+\$4,200.00', isPositive: true, icon: LucideIcons.banknote,
        ),
      ]),
    ]),
  ),
);
