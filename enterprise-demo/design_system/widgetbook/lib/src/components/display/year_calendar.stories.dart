import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'year_calendar.stories.g.dart';

const meta = Meta<YearCalendar>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    yearSelectStart: IntArg(DateTime.now().year - 7),
    value: IntArg(DateTime.now().year),
    now: NullableDateTimeArg(DateTime.now()),
    onChanged: BuilderArg(
      (context) => (int year) {
        final args = WidgetbookState.of(context).story!.args as _Args;
        args.valueArg.update(context, year);
      },
    ),
  ),
);
