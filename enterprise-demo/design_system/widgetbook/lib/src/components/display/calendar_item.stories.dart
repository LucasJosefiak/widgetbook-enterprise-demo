import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'calendar_item.stories.g.dart';

const meta = Meta<CalendarItem>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(const Text('15')),
    state: EnumArg(DateState.enabled, values: DateState.values),
    indexAtRow: Arg.fixed(0),
    rowCount: Arg.fixed(0),
    width: Arg.fixed<double?>(null),
    height: Arg.fixed<double?>(null),
  ),
);
