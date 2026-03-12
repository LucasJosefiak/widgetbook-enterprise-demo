import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'multiple_choice.stories.g.dart';

const meta = Meta<MultipleChoice>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    child: Arg.fixed(
      const Column(
        mainAxisSize: MainAxisSize.min,
        children: [Text('Monthly'), Text('Yearly'), Text('Lifetime')],
      ),
    ),
  ),
);
