import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'icon_container.stories.g.dart';

const meta = Meta<IconContainer>();

final $Default = _Story(
  name: 'Default',
  args: _Args(icon: Arg.fixed(const Icon(Icons.star))),
);
