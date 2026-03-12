import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:vault_app/screens/screens.dart';
import 'package:widgetbook/widgetbook.dart';

part 'send_money_screen.stories.g.dart';

const meta = Meta<SendMoneyScreen>(
  path: 'screens',
);

final $Default = _Story(
  name: 'Default',
  args: _Args(
    amount: DoubleArg(
      250,
      style: SliderDoubleArgStyle(min: 1, max: 10000, divisions: 100),
    ),
    note: StringArg('Dinner split'),
    sourceAccount: StringArg('Checking Account'),
    sourceBalance: DoubleArg(
      18240.50,
      style: SliderDoubleArgStyle(min: 0, max: 50000, divisions: 100),
    ),
    recipient: Arg.fixed(const Contact(
      name: 'Sarah Mitchell',
      initials: 'SM',
      handle: '@sarah.mitchell',
    )),
    recentContacts: Arg.fixed(const [
      Contact(name: 'Sarah M.', initials: 'SM', handle: '@sarah'),
      Contact(name: 'John D.', initials: 'JD', handle: '@john'),
      Contact(name: 'Emma W.', initials: 'EW', handle: '@emma'),
      Contact(name: 'Mike K.', initials: 'MK', handle: '@mike'),
      Contact(name: 'Lisa R.', initials: 'LR', handle: '@lisa'),
    ]),
  ),
);
