import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'resizable_pane.stories.g.dart';

const meta = Meta<ResizablePane>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Center(child: Text('Sidebar')))),
);
