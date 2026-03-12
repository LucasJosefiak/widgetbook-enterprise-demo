import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:widgetbook/widgetbook.dart';

part 'selected_button.stories.g.dart';

const meta = Meta<SelectedButton>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Selected'))),
);
