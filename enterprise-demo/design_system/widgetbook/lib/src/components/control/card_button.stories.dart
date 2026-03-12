import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'card_button.stories.g.dart';

const meta = Meta<CardButton>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(
      const Column(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(Icons.folder), SizedBox(height: 4), Text('Project')],
      ),
    ),
  ),
);
