import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'accordion_item.stories.g.dart';

const meta = Meta<AccordionItem>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    trigger: Arg.fixed(const Text('Trigger')),
    content: Arg.fixed(const Text('Content')),
  ),
);
