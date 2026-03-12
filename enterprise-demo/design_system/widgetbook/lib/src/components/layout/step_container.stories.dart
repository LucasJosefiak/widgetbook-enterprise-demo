import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'step_container.stories.g.dart';

const meta = Meta<StepContainer>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(const Text('Create your account')),
    actions: Arg.fixed(const [Text('Item 1'), Text('Item 2')]),
  ),
);
