import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'month_calendar.stories.g.dart';

const meta = Meta<MonthCalendar>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    value: Arg.fixed(CalendarView.now()),
    onChanged: Arg.fixed((_) {}),
  ),
);
