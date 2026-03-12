import 'dart:async';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:widgetbook/widgetbook.dart';

part 'future_or_builder.stories.g.dart';

const meta = Meta<FutureOrBuilder>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    future: Arg.fixed('hello'),
    builder: Arg.fixed((context, value) => Text('\$value')),
  ),
);
