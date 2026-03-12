import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'dart:ui' as ui;
import 'dart:ui' show BoxHeightStyle, BoxWidthStyle;
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:widgetbook/widgetbook.dart';

part 'chip_input.stories.g.dart';

const meta = Meta<ChipInput>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    chipBuilder: Arg.fixed((context, value) => Chip(child: Text('\$value'))),
    onChipSubmitted: Arg.fixed((_) => null),
  ),
);
