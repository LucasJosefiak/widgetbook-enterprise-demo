import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'form_entry.stories.g.dart';

const meta = Meta<FormEntry>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    key: Arg.fixed(FormKey<String>('field')),
    child: Arg.fixed(const Text('Enter your name')),
  ),
);
