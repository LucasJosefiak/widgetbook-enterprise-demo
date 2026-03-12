import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'accordion.stories.g.dart';

const meta = Meta<Accordion>();

final $Default = _Story(
  name: 'Default',
  args: _Args(items: Arg.fixed(const [Text('Item 1'), Text('Item 2')])),
);
