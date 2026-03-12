import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'primary_badge.stories.g.dart';

const meta = Meta<PrimaryBadge>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Badge'))),
);
