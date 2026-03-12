import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'wrapper.stories.g.dart';

const meta = Meta<Wrapper>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Wrapped Content'))),
);
