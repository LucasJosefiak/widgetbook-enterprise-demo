import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'command_item.stories.g.dart';

const meta = Meta<CommandItem>();

final $Default = _Story(
  name: 'Default',
  args: _Args(title: Arg.fixed(const Text('Title'))),
);
