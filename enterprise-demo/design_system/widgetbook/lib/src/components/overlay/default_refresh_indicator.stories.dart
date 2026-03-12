import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'default_refresh_indicator.stories.g.dart';

const meta = Meta<DefaultRefreshIndicator>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    stage: Arg.fixed(
      RefreshTriggerStage(
        TriggerStage.idle,
        const AlwaysStoppedAnimation(0.0),
        Axis.vertical,
        false,
      ),
    ),
  ),
);
