import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'controlled_radio_group.stories.g.dart';

const meta = Meta<ControlledRadioGroup>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    child: Arg.fixed(
      const Column(
        mainAxisSize: MainAxisSize.min,
        children: [Text('Email'), Text('SMS'), Text('Push notification')],
      ),
    ),
  ),
);
