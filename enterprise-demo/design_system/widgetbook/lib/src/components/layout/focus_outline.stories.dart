import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'focus_outline.stories.g.dart';

const meta = Meta<FocusOutline>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Focus me'))),
);
