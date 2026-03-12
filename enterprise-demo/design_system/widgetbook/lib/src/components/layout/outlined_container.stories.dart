import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'outlined_container.stories.g.dart';

const meta = Meta<OutlinedContainer>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(
      const Padding(padding: EdgeInsets.all(16), child: Text('Settings')),
    ),
  ),
);
