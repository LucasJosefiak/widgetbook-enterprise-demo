import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:widgetbook/widgetbook.dart' hide ThemeMode;

part 'shadcn_layer.stories.g.dart';

const meta = Meta<ShadcnLayer>();

final $Default = _Story(
  name: 'Default',
  args: _Args(theme: Arg.fixed(ThemeData())),
);
