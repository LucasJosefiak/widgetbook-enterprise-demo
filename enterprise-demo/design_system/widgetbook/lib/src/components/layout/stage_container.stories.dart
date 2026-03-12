import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'stage_container.stories.g.dart';

const meta = Meta<StageContainer>();

final $Default = _Story(
  name: 'Default',
  args: _Args(builder: Arg.fixed((context, value) => Text('\$value'))),
);
