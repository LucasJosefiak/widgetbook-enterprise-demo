import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'popover_layout.stories.g.dart';

const meta = Meta<PopoverLayout>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    alignment: Arg.fixed(Alignment.center),
    anchorAlignment: Arg.fixed(Alignment.center),
    margin: Arg.fixed(const EdgeInsets.all(16)),
    child: Arg.fixed(
      const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dimensions', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text('Set the dimensions of the layer.'),
          ],
        ),
      ),
    ),
    scaleAlignment: Arg.fixed(Alignment.center),
  ),
);
