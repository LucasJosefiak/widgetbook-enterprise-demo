import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'step_item.stories.g.dart';

const meta = Meta<StepItem>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    title: Arg.fixed(const Text('Title')),
    content: Arg.fixed(const [Text('Item 1'), Text('Item 2')]),
  ),
);
