import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'separated_flex.stories.g.dart';

const meta = Meta<SeparatedFlex>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    children: Arg.fixed(const [Text('Item 1'), Text('Item 2')]),
    separator: Arg.fixed(const SizedBox(width: 8)),
  ),
);
