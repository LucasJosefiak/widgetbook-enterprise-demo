import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'controlled_select.stories.g.dart';

const meta = Meta<ControlledSelect>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    popup: Arg.fixed((context) => const Text('Content')),
    itemBuilder: Arg.fixed((context, value) => Text('\$value')),
  ),
);
