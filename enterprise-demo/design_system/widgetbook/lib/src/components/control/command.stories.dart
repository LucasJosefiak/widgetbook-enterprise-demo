import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'command.stories.g.dart';

const meta = Meta<Command>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    builder: Arg.fixed(
      (context, query) => Stream.value(const [Text('Result')]),
    ),
  ),
);
