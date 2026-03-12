import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'select_item.stories.g.dart';

const meta = Meta<SelectItem>();

final $Default = _Story(
  name: 'Default',
  args: _Args(builder: Arg.fixed((context) => const Text('Content'))),
);
