import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'navigation_slot.stories.g.dart';

const meta = Meta<NavigationSlot>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    leading: Arg.fixed(const Icon(Icons.star)),
    title: Arg.fixed(const Text('Title')),
  ),
);
