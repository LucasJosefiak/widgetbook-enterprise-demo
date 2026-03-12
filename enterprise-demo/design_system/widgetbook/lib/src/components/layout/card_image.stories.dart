import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'card_image.stories.g.dart';

const meta = Meta<CardImage>();

final $Default = _Story(
  name: 'Default',
  args: _Args(image: Arg.fixed(const Placeholder())),
);
