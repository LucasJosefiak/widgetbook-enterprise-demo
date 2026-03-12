import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:vault_app/screens/screens.dart';
import 'package:widgetbook/widgetbook.dart';

part 'sign_in_screen.stories.g.dart';

const meta = Meta<SignInScreen>(
  path: 'screens',
);

final $Default = _Story(
  name: 'Default',
  args: _Args(
    appName: StringArg('Vault'),
  ),
);
