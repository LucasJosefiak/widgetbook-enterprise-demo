import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'multiple_answer.stories.g.dart';

const meta = Meta<MultipleAnswer>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    child: Arg.fixed(
      const Column(
        mainAxisSize: MainAxisSize.min,
        children: [Text('Option A'), Text('Option B'), Text('Option C')],
      ),
    ),
  ),
);
