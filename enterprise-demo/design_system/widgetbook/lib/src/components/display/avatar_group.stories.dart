import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'avatar_group.stories.g.dart';

const meta = MetaWithArgs<AvatarGroup, AvatarGroupArgs>();

class AvatarGroupArgs {
  final Axis direction;
  final double gap;

  AvatarGroupArgs({this.direction = Axis.horizontal, this.gap = 4});
}

const _avatars = [
  Avatar(initials: 'SU', backgroundColor: Color(0xFFDB4437)),
  Avatar(initials: 'SU', backgroundColor: Color(0xFF4285F4)),
  Avatar(initials: 'SU', backgroundColor: Color(0xFF0F9D58)),
  Avatar(initials: 'SU', backgroundColor: Color(0xFFF4B400)),
];

final $Default = _Story(
  args: _Args(
    direction: EnumArg(Axis.horizontal, values: Axis.values),
    gap: DoubleArg(
      4,
      style: SliderDoubleArgStyle(min: 0, max: 16, divisions: 8),
    ),
  ),
  builder: (context, args) {
    final alignment = args.direction == Axis.horizontal
        ? const Alignment(-0.5, 0)
        : const Alignment(0, -0.5);
    return AvatarGroup(alignment: alignment, gap: args.gap, children: _avatars);
  },
);
