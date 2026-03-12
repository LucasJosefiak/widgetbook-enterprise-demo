import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'resizable_table.stories.g.dart';

const meta = Meta<ResizableTable>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    rows: Arg.fixed(const []),
    controller: Arg.fixed(
      ResizableTableController(defaultColumnWidth: 100, defaultRowHeight: 40),
    ),
  ),
);
