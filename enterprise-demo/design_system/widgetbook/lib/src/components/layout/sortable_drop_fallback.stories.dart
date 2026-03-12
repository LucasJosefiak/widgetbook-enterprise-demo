import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'sortable_drop_fallback.stories.g.dart';

const meta = Meta<SortableDropFallback>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(child: Arg.fixed(const Text('Drop here'))),
);
