import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:vault_app/screens/screens.dart';
import 'package:widgetbook/widgetbook.dart';

part 'settings_screen.stories.g.dart';

const meta = Meta<SettingsScreen>(
  path: 'screens',
);

final $Default = _Story(
  name: 'Default',
  args: _Args(
    userName: StringArg('Alex Johnson'),
    email: StringArg('alex@example.com'),
  ),
);
