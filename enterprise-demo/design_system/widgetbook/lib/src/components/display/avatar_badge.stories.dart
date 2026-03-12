import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'avatar_badge.stories.g.dart';

const meta = Meta<AvatarBadge>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    size: DoubleArg(
      12,
      style: SliderDoubleArgStyle(min: 4, max: 48, divisions: 11),
    ),
    borderRadius: DoubleArg(
      12,
      style: SliderDoubleArgStyle(min: 0, max: 24, divisions: 12),
    ),
    color: ColorArg(Colors.green),
  ),
);
