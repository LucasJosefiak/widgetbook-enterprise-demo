import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'step_title.stories.g.dart';

const meta = Meta<StepTitle>();

final $Default = _Story(
  name: 'Default',
  args: _Args(title: Arg.fixed(const Text('Title'))),
);
