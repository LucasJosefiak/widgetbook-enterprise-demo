import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'wrapped_text.stories.g.dart';

const meta = Meta<WrappedText>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Formatted Text'))),
);
