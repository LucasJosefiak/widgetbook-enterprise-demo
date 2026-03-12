import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'pagination.stories.g.dart';

const meta = Meta<Pagination>();

final $Default = _Story(
  name: 'Default',
  args: _Args(onPageChanged: Arg.fixed((_) {})),
);
