import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'controlled_multiple_choice.stories.g.dart';

const meta = Meta<ControlledMultipleChoice>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    child: Arg.fixed(
      const Column(
        mainAxisSize: MainAxisSize.min,
        children: [Text('Small'), Text('Medium'), Text('Large')],
      ),
    ),
  ),
);
