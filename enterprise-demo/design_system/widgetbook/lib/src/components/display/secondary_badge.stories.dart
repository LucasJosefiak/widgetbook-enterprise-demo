import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'secondary_badge.stories.g.dart';

const meta = Meta<SecondaryBadge>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Secondary'))),
);
