import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'tab_pane.stories.g.dart';

const meta = Meta<TabPane>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    items: Arg.fixed(const []),
    itemBuilder: Arg.fixed(
      (context, data, index) => TabChildWidget(child: const Text('Tab')),
    ),
    onFocused: Arg.fixed((_) {}),
    child: Arg.fixed(const Text('Tab content goes here')),
  ),
);
