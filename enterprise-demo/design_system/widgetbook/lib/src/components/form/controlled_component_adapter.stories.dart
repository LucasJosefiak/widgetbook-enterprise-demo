import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'controlled_component_adapter.stories.g.dart';

const meta = Meta<ControlledComponentAdapter>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(builder: Arg.fixed((context, value) => Text('\$value'))),
);
