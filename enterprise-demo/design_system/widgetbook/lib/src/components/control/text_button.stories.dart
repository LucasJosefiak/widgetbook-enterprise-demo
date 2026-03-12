import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:widgetbook/widgetbook.dart';

part 'text_button.stories.g.dart';

const meta = Meta<TextButton>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Sign in'))),
);
