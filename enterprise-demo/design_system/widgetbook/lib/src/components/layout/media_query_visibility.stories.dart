import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'media_query_visibility.stories.g.dart';

const meta = Meta<MediaQueryVisibility>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Visible on desktop'))),
);
