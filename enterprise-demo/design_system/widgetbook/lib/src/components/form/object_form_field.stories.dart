import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'object_form_field.stories.g.dart';

const meta = Meta<ObjectFormField>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    placeholder: Arg.fixed(const Text('Select...')),
    builder: Arg.fixed((context, value) => Text('\$value')),
    editorBuilder: Arg.fixed((context, value) => Text('\$value')),
  ),
);
