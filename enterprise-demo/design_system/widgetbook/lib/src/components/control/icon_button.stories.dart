import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:widgetbook/widgetbook.dart';

part 'icon_button.stories.g.dart';

const meta = Meta<IconButton>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    icon: Arg.fixed(const Icon(Icons.star)),
    variance: Arg.fixed(ButtonVariance.primary),
  ),
);
