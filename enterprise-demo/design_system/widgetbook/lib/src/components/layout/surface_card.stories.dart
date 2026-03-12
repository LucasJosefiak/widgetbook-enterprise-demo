import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'surface_card.stories.g.dart';

const meta = Meta<SurfaceCard>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(
      const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notifications',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text('You have 3 unread messages.'),
          ],
        ),
      ),
    ),
  ),
);
