import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'surface_blur.stories.g.dart';

const meta = Meta<SurfaceBlur>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Blurred Background'))),
);
