import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'density_container_padding.stories.g.dart';

const meta = Meta<DensityContainerPadding>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    padding: Arg.fixed(const EdgeInsets.all(16)),
    child: Arg.fixed(const Text('Container')),
  ),
);
