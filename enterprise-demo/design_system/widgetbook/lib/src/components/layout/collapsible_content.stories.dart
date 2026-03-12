import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'collapsible_content.stories.g.dart';

const meta = Meta<CollapsibleContent>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(
      const Padding(
        padding: EdgeInsets.all(8),
        child: Text('Yes. It adheres to the WAI-ARIA design pattern.'),
      ),
    ),
  ),
);
