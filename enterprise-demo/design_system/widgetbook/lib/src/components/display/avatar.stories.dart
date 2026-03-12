import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:widgetbook/widgetbook.dart';

part 'avatar.stories.g.dart';

const meta = Meta<Avatar>();

final $default = _Story(
  args: _Args(
    initials: StringArg(Avatar.getInitials('sunarya-thito')),
    backgroundColor: ColorArg(Colors.gray),
    size: DoubleArg(
      64,
      style: SliderDoubleArgStyle(min: 16, max: 200, divisions: 10),
    ),
    borderRadius: DoubleArg(
      2,
      style: SliderDoubleArgStyle(min: 0, max: 100, divisions: 10),
    ),
    badge: Arg.fixed(const AvatarBadge(size: 16, color: Colors.green)),
    badgeAlignment: NullableSingleArg<AlignmentGeometry>(
      null,
      values: [
        Alignment.topLeft,
        Alignment.topRight,
        Alignment.bottomLeft,
        Alignment.bottomRight,
      ],
      labelBuilder: (value) => switch (value) {
        Alignment.topLeft => 'topLeft',
        Alignment.topRight => 'topRight',
        Alignment.bottomLeft => 'bottomLeft',
        Alignment.bottomRight => 'bottomRight',
        _ => value.toString(),
      },
    ),
  ),
);
