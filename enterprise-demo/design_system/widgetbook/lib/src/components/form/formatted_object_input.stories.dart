import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'formatted_object_input.stories.g.dart';

const meta = Meta<FormattedObjectInput>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    converter: Arg.fixed(
      BiDirectionalConvert<String?, List<String?>>(
        (v) => v != null ? [v] : [],
        (l) => l.isNotEmpty ? l[0] : null,
      ),
    ),
    parts: Arg.fixed(const []),
  ),
);
