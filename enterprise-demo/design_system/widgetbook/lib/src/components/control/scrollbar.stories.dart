import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:widgetbook/widgetbook.dart';

part 'scrollbar.stories.g.dart';

const meta = Meta<Scrollbar>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(
      SizedBox(
        height: 200,
        child: ListView(children: List.generate(20, (i) => Text('Item \$i'))),
      ),
    ),
  ),
);
