import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'form_inline.stories.g.dart';

const meta = Meta<FormInline>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    key: Arg.fixed(FormKey<String>('field')),
    label: Arg.fixed(const Text('Label')),
    child: Arg.fixed(const Text('Quick search')),
  ),
);
