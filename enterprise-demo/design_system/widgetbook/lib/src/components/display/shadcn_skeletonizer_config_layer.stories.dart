import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'shadcn_skeletonizer_config_layer.stories.g.dart';

const meta = Meta<ShadcnSkeletonizerConfigLayer>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    theme: Arg.fixed(ThemeData()),
    child: Arg.fixed(
      const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Placeholder(fallbackHeight: 48, fallbackWidth: 48),
          SizedBox(height: 8),
          Placeholder(fallbackHeight: 16, fallbackWidth: 200),
        ],
      ),
    ),
  ),
);
