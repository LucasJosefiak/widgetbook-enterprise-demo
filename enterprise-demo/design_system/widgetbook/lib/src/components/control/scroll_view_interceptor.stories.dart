import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'scroll_view_interceptor.stories.g.dart';

const meta = Meta<ScrollViewInterceptor>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(
      SizedBox(
        height: 200,
        child: ListView(
          children: const [Text('Item 1'), Text('Item 2'), Text('Item 3')],
        ),
      ),
    ),
  ),
);
