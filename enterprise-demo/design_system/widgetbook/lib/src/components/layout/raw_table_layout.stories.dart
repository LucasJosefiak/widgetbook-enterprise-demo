import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'raw_table_layout.stories.g.dart';

const meta = Meta<RawTableLayout>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    width: Arg.fixed((_) => const FlexTableSize()),
    height: Arg.fixed((_) => const FlexTableSize()),
  ),
);
