import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'form_entry_interceptor.stories.g.dart';

const meta = Meta<FormEntryInterceptor>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(child: Arg.fixed(const Text('Form Entry'))),
);
