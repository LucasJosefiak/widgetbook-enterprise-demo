import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'navigation_group.stories.g.dart';

const meta = Meta<NavigationGroup>();

final $Default = _Story(
  name: 'Default',
  args: _Args(label: Arg.fixed(const Text('Label'))),
);
