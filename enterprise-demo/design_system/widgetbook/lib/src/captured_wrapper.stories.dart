import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'captured_wrapper.stories.g.dart';

const meta = Meta<CapturedWrapper>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Captured Content'))),
);
