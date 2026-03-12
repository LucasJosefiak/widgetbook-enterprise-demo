import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'error_filter.stories.g.dart';

const meta = Meta<ErrorFilter>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Error Boundary'))),
);
