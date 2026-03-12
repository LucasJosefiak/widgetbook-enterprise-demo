import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'positioned.stories.g.dart';

const meta = Meta<Positioned>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Positioned'))),
);
