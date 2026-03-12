import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'radio_card.stories.g.dart';

const meta = Meta<RadioCard>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    child: Arg.fixed(
      const Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Pro Plan', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('For growing businesses.'),
          ],
        ),
      ),
    ),
    value: Arg.fixed('option1'),
  ),
);
