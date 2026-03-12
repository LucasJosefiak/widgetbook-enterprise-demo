import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:vault_app/screens/screens.dart';
import 'package:widgetbook/widgetbook.dart';

part 'otp_screen.stories.g.dart';

const meta = Meta<OtpScreen>(
  path: 'screens',
);

final $Default = _Story(
  name: 'Default',
  args: _Args(
    email: StringArg('alex@example.com'),
    codeLength: Arg.fixed(5),
    timerText: StringArg('2:34'),
  ),
);
