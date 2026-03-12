import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'refresh_trigger.stories.g.dart';

const meta = Meta<RefreshTrigger>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Center(child: Text('Pull to refresh')))),
);
