import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'navigation_button.stories.g.dart';

const meta = Meta<NavigationButton>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Dashboard'))),
);
