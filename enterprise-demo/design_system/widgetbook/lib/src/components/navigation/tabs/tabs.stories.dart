import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'tabs.stories.g.dart';

const meta = Meta<Tabs>();

final $Default = _Story(
  name: 'Default',
  args: _Args(onChanged: Arg.fixed((_) {}), children: Arg.fixed(const [])),
);
