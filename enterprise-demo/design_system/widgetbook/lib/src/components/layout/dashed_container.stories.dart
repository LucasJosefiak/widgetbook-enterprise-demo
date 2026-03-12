import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'dashed_container.stories.g.dart';

const meta = Meta<DashedContainer>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Center(child: Text('Drop files here')))),
);
