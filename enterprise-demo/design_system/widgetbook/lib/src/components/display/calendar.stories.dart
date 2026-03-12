import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'calendar.stories.g.dart';

const meta = Meta<Calendar>();

/// A Calendar subclass that manages selection state internally,
/// making it interactive in Widgetbook without external state management.
class _InteractiveCalendar extends Calendar {
  const _InteractiveCalendar({
    super.now,
    super.value,
    required super.view,
    required super.selectionMode,
    super.onChanged,
    super.isDateEnabled,
    super.stateBuilder,
  });

  @override
  State<Calendar> createState() => _InteractiveCalendarState();
}

class _InteractiveCalendarState extends State<_InteractiveCalendar> {
  CalendarValue? _value;

  @override
  void initState() {
    super.initState();
    _value = widget.value;
  }

  @override
  void didUpdateWidget(covariant _InteractiveCalendar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectionMode != widget.selectionMode) {
      _value = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Calendar(
      now: widget.now,
      view: widget.view,
      selectionMode: widget.selectionMode,
      value: _value,
      onChanged: (value) {
        setState(() => _value = value);
        widget.onChanged?.call(value);
      },
      isDateEnabled: widget.isDateEnabled,
      stateBuilder: widget.stateBuilder,
    );
  }
}

final $Default = _Story(
  name: 'Default',
  args: _Args(view: Arg.fixed(CalendarView.now())),
  builder: (context, args) => _InteractiveCalendar(
    now: args.now,
    value: args.value,
    view: args.view,
    selectionMode: args.selectionMode,
    onChanged: args.onChanged,
    isDateEnabled: args.isDateEnabled,
    stateBuilder: args.stateBuilder,
  ),
);
