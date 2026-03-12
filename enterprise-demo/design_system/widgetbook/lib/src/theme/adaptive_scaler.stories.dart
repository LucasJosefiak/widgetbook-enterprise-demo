import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'adaptive_scaler.stories.g.dart';

const meta = Meta<AdaptiveScaler>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    scaling: Arg.fixed(const AdaptiveScaling()),
    child: Arg.fixed(const Text('Scaled Content')),
  ),
);
