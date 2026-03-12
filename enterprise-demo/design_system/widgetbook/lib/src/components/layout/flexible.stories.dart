import 'package:flutter/rendering.dart' as rendering;
import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'flexible.stories.g.dart';

const meta = Meta<Flexible>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Flexible Content'))),
);
