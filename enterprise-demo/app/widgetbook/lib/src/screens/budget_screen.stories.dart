import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:vault_app/screens/screens.dart';
import 'package:widgetbook/widgetbook.dart';

part 'budget_screen.stories.g.dart';

const meta = Meta<BudgetScreen>(
  path: 'screens',
);

final $Default = _Story(
  name: 'Default',
  args: _Args(
    month: StringArg('March 2026'),
    totalSpent: DoubleArg(
      3248,
      style: SliderDoubleArgStyle(min: 0, max: 10000, divisions: 100),
    ),
    totalBudget: DoubleArg(
      4500,
      style: SliderDoubleArgStyle(min: 1000, max: 10000, divisions: 90),
    ),
    categories: Arg.fixed(const [
      BudgetCategory(name: 'Food & Dining', spent: 842, budget: 1000),
      BudgetCategory(name: 'Transport', spent: 524, budget: 600),
      BudgetCategory(name: 'Shopping', spent: 698, budget: 800),
      BudgetCategory(name: 'Bills & Utilities', spent: 1184, budget: 1200),
    ]),
  ),
);
