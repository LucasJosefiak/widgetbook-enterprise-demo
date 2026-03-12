import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'shadcn_ui.stories.g.dart';

const meta = Meta<ShadcnUI>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('App Content'))),
);
