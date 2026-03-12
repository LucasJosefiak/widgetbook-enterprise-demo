import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'scaffold.stories.g.dart';

const meta = Meta<Scaffold>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Center(child: Text('Page Content')))),
);
