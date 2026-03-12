import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'destructive_badge.stories.g.dart';

const meta = Meta<DestructiveBadge>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Error'))),
);
