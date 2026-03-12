import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'eye_dropper_layer.stories.g.dart';

const meta = Meta<EyeDropperLayer>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Center(child: Text('Pick a color')))),
);
