import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'accordion_trigger.stories.g.dart';

const meta = Meta<AccordionTrigger>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Is it accessible?'))),
);
