import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'form_field.stories.g.dart';

const meta = Meta<FormField>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    key: Arg.fixed(FormKey<String>('field')),
    label: Arg.fixed(const Text('Label')),
    child: Arg.fixed(const Text('Username')),
  ),
);
