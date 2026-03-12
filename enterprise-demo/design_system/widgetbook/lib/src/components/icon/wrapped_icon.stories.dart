import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'wrapped_icon.stories.g.dart';

const meta = Meta<WrappedIcon>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    data: Arg.fixed((context, theme) => const IconThemeData()),
    child: Arg.fixed(const Icon(Icons.star)),
  ),
);
