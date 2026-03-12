import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:vault_app/screens/screens.dart';
import 'package:widgetbook/widgetbook.dart';

part 'transfer_confirmation_screen.stories.g.dart';

const meta = Meta<TransferConfirmationScreen>(
  path: 'screens',
);

final $Default = _Story(
  name: 'Default',
  args: _Args(
    amount: DoubleArg(
      250.00,
      style: SliderDoubleArgStyle(min: 1, max: 10000, divisions: 100),
    ),
    recipientName: StringArg('Sarah Mitchell'),
    recipientInitials: StringArg('SM'),
    sourceAccount: StringArg('Checking ****4829'),
    date: StringArg('Mar 12, 2026'),
    reference: StringArg('TXN-2026031247'),
    note: StringArg('Dinner split'),
    fee: StringArg('Free'),
  ),
);
