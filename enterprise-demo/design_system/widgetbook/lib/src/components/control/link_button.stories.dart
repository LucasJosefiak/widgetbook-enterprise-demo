import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'link_button.stories.g.dart';

const meta = Meta<LinkButton>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Learn more'))),
);
