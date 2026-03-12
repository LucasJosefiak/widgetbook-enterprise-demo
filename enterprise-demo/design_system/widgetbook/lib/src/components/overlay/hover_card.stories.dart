import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'hover_card.stories.g.dart';

const meta = Meta<HoverCard>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(const Text('@nextjs')),
    hoverBuilder: Arg.fixed((context) => const Text('Content')),
  ),
);
