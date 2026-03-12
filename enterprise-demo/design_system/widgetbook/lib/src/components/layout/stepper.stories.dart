import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'stepper.stories.g.dart';

const meta = Meta<Stepper>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    controller: Arg.fixed(StepperController()),
    steps: Arg.fixed(const []),
  ),
);
